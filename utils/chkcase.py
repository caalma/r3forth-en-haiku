#!/usr/bin/env python3
# chkcase.py - r3forth: referencias a archivos con mayusculas/minusculas distintas
#
# Windows ignora mayusculas/minusculas en los nombres de archivo; Linux, Haiku y
# macOS (segun el volumen) no. Este script recorre el proyecto, busca las
# referencias a otros archivos y avisa de las que NO coinciden EXACTAMENTE con el
# nombre real que hay en el disco. No modifica nada: solo informa.
#
# Uso (desde la raiz del proyecto, donde esta main.r3):
#     python3 utils/chkcase.py                  informe de discrepancias
#     python3 utils/chkcase.py --by-file        agrupado por archivo que referencia
#     python3 utils/chkcase.py --missing        ademas: referencias que no existen
#     python3 utils/chkcase.py --list lista.txt usa una lista de archivos (find . -type f)
#                                               en lugar de recorrer el disco
#     python3 utils/chkcase.py --help           todas las opciones
#
# Codigo de salida: 0 sin discrepancias, 1 con discrepancias (sirve para scripts).
#
# Que busca:
#   * includes de r3:      ^r3/lib/Console.r3      (tambien ^./otro.r3 y las lineas
#                          con marca de sistema: |LIN| ^r3/lib/...)
#   * cadenas en codigo r3: "media/img/Foto.PNG" load   (cadenas que parecen rutas)
#   * en otros archivos de texto (.txt .mem .sh .sha .mtl ...): palabras que
#     parecen rutas, y las directivas mtllib / map_Kd de .obj y .mtl
#   * rutas con \  (estilo Windows) que existen con /
#   * cadenas de formato:  "media/img/%s.png"  -> se verifica la carpeta
#
# Solo usa la biblioteca estandar de Python 3.

import argparse
import json
import os
import re
import sys
from collections import defaultdict, OrderedDict

# ----------------------------------------------------------------------------
# configuracion por defecto

SKIP_DIRS = {'.git', '.svn', '.hg', '__pycache__', 'node_modules'}

# extensiones de archivos de texto que se revisan buscando referencias
SCAN_EXT = ['r3', 'r3a', 'txt', 'mem', 'sh', 'sha', 'vs', 'fs', 'vert', 'frag',
            'mtl', 'obj', 'map', 'ssm', 'ssv', 'xml', 'yaml', 'cpp', 'h']

# extensiones que se consideran "de codigo r3" (analisis con tokenizador r3)
R3_EXT = {'r3', 'r3a'}

# extensiones conocidas de archivos referenciables (se suman las que hay en el proyecto)
KNOWN_EXT = ['r3', 'r3a', 'png', 'jpg', 'jpeg', 'gif', 'bmp', 'tga', 'mp3', 'wav',
             'ogg', 'ttf', 'otf', 'obj', 'mtl', 'objm', 'txt', 'mem', 'md', 'sh',
             'asm', 'sha', 'vs', 'fs', 'vert', 'frag', 'vox', 'ssm', 'ssv', 'map',
             'bmap', 'iqm', 'dae', 'xml', 'csv', 'db', 'bvh', 'zip', 'pdf', 'json',
             'yaml', 'js', 'html', 'css']

MAX_SCAN_BYTES = 8 * 1024 * 1024    # no leer archivos de texto mas grandes que esto
                                    # (los .obj grandes solo se leen buscando mtllib)

# marcas de sistema de r3: "|LIN| codigo..." (el resto de la linea ES codigo)
OS_TAG = re.compile(r'\|(WIN|LIN|MAC|RPI|HAI|META)\|')


# ----------------------------------------------------------------------------
# indice de archivos reales

class Index(object):
    """Archivos y carpetas reales (nombres exactos) y busqueda sin distinguir caso."""

    def __init__(self):
        self.files = set()                    # 'r3/lib/console.r3'
        self.dirs = set([''])                 # 'r3', 'r3/lib', ...
        self.children = defaultdict(dict)     # dir -> {nombre_exacto: 'f' o 'd'}
        self.lower = defaultdict(list)        # (dir, nombre.lower()) -> [nombres]

    def add_file(self, path):
        path = path.strip('/')
        if not path:
            return
        parts = path.split('/')
        d = ''
        for i, name in enumerate(parts):
            last = (i == len(parts) - 1)
            kind = 'f' if last else 'd'
            if name not in self.children[d]:
                self.children[d][name] = kind
                self.lower[(d, name.lower())].append(name)
            if not last:
                d = d + '/' + name if d else name
                self.dirs.add(d)
        self.files.add(path)

    def exists_exact(self, path):
        return path in self.files or path in self.dirs

    def resolve(self, path, want_dir=False):
        """Recorre 'path' componente a componente.
        Devuelve (estado, ruta_real, diferencias, extra)
          estado: 'ok' | 'case' | 'ambiguous' | 'missing'
          diferencias: [(escrito, real), ...] por componente
        """
        parts = [p for p in path.split('/') if p not in ('', '.')]
        cur = ''
        real = []
        diffs = []
        for i, name in enumerate(parts):
            kids = self.children.get(cur, {})
            if name in kids:
                real.append(name)
            else:
                cands = self.lower.get((cur, name.lower()), [])
                if len(cands) == 1:
                    real.append(cands[0])
                    diffs.append((name, cands[0]))
                elif len(cands) > 1:
                    return 'ambiguous', None, diffs, cands
                else:
                    return 'missing', None, diffs, (cur, name)
            cur = '/'.join(real)
            # un componente intermedio tiene que ser carpeta
            if i < len(parts) - 1 and cur not in self.dirs:
                return 'missing', None, diffs, (cur, parts[i + 1])
        if diffs:
            return 'case', '/'.join(real), diffs, None
        return 'ok', '/'.join(real), diffs, None

    def case_collisions(self):
        """Nombres que solo difieren en mayusculas/minusculas (chocan en Windows/Mac)."""
        out = []
        for (d, low), names in self.lower.items():
            if len(names) > 1:
                out.append([(d + '/' + n if d else n) for n in sorted(names)])
        return sorted(out)


def build_index_from_disk(root):
    idx = Index()
    root = os.path.abspath(root)
    for dp, dn, fn in os.walk(root):
        dn[:] = [d for d in dn if d not in SKIP_DIRS]
        rel = os.path.relpath(dp, root)
        rel = '' if rel == '.' else rel.replace(os.sep, '/')
        for d in dn:
            p = rel + '/' + d if rel else d
            idx.dirs.add(p)
            parent = rel
            if d not in idx.children[parent]:
                idx.children[parent][d] = 'd'
                idx.lower[(parent, d.lower())].append(d)
        for f in fn:
            p = rel + '/' + f if rel else f
            idx.add_file(p)
    return idx


def build_index_from_list(listfile):
    idx = Index()
    with open(listfile, encoding='utf-8', errors='replace') as fh:
        for line in fh:
            p = line.strip().replace('\\', '/')
            if not p:
                continue
            while p.startswith('./'):
                p = p[2:]
            idx.add_file(p)
    return idx


# ----------------------------------------------------------------------------
# lectura de archivos

def read_text(path, limit=MAX_SCAN_BYTES):
    """Devuelve el texto o None si parece binario / es demasiado grande."""
    try:
        size = os.path.getsize(path)
        if size > limit:
            return None
        with open(path, 'rb') as fh:
            data = fh.read()
    except (OSError, IOError):
        return None
    if b'\0' in data[:4096]:
        return None
    text = data.decode('utf-8', errors='replace') if is_utf8(data) \
        else data.decode('latin-1')
    return text.replace('\r\n', '\n').replace('\r', '\n')


def is_utf8(data):
    try:
        data.decode('utf-8')
        return True
    except UnicodeDecodeError:
        return False


# ----------------------------------------------------------------------------
# extraccion de referencias

class Ref(object):
    __slots__ = ('line', 'text', 'kind', 'base', 'orig')

    def __init__(self, line, text, kind, base='', orig=None):
        self.line = line        # nro de linea (1..)
        self.text = text        # ruta (con / ) para comprobar
        self.kind = kind        # 'include' | 'cadena' | 'texto' | 'mtllib' | 'textura'
        self.base = base        # carpeta contra la que se resuelve primero ('' = raiz)
        self.orig = text if orig is None else orig    # tal como esta escrita en el archivo


def r3_tokens(text, with_comments=False):
    """Recorre codigo r3 devolviendo ('inc'|'str'|'cmt', valor, linea)."""
    n = len(text)
    i = 0
    line = 1
    while i < n:
        c = text[i]
        if c == '\n':
            line += 1
            i += 1
        elif c in ' \t\f\v':
            i += 1
        elif c == '"':                      # cadena ("" = comilla); puede abarcar lineas
            j = i + 1
            buf = []
            start = line
            while j < n:
                if text[j] == '"':
                    if j + 1 < n and text[j + 1] == '"':
                        buf.append('"')
                        j += 2
                        continue
                    break
                if text[j] == '\n':
                    line += 1
                buf.append(text[j])
                j += 1
            yield 'str', ''.join(buf), start
            i = j + 1
        elif c == '|':                      # comentario, o marca de sistema + codigo
            m = OS_TAG.match(text, i)
            if m:
                i = m.end()
            else:
                j = text.find('\n', i)
                j = n if j < 0 else j
                if with_comments:
                    yield 'cmt', text[i + 1:j], line
                i = j
        elif c == '^':                      # include: el resto de la linea
            j = text.find('\n', i)
            j = n if j < 0 else j
            yield 'inc', text[i + 1:j].strip(), line
            i = j
        else:                               # palabra: hasta el siguiente blanco
            while i < n and text[i] not in ' \t\f\v\n':
                i += 1


PATH_PUNCT = '"\',;:()[]{}<>=`'


def looks_like_paths(s, topdirs, known_ext):
    """De una cadena (puede ser una linea de comando) saca los trozos que parecen rutas."""
    out = []
    s = s.strip()
    if not s or len(s) > 400:
        return out
    for tok in s.split():
        tok = tok.strip(PATH_PUNCT).lstrip('^')     # "^r3/lib/x.r3" dentro de una cadena
        if not tok or tok.startswith(('http:', 'https:', 'ftp:', '-', '$', '%', '#', '~', '/')):
            continue
        t = tok.replace('\\', '/')
        # parte fija antes de un % (formato printf)
        if '%' in t:
            pre = t.split('%', 1)[0]
            if '/' not in pre:
                continue
            d = pre.rsplit('/', 1)[0]           # solo se verifica la carpeta
            first = d.lstrip('./').split('/')[0] if d else ''
            if first in topdirs or d.startswith('./'):
                out.append((tok, d + '/'))
            continue
        base = os.path.basename(t.rstrip('/'))
        ext = base.rsplit('.', 1)[-1].lower() if '.' in base[1:] else ''
        first = t.lstrip('./').split('/')[0] if '/' in t else ''
        isdir_ref = t.endswith('/') and (first in topdirs or t.startswith('./'))
        if isdir_ref or (ext and ext in known_ext and len(base) > len(ext) + 1) \
                or (first in topdirs and '/' in t):
            out.append((tok, t))
    return out


def refs_from_r3(text, topdirs, known_ext, with_comments=False):
    refs = []
    for kind, val, line in r3_tokens(text, with_comments):
        if kind == 'inc':
            if val:
                refs.append(Ref(line, val, 'include'))
        elif kind == 'str':
            for orig, norm in looks_like_paths(val, topdirs, known_ext):
                refs.append(Ref(line, norm, 'cadena', orig=orig))
        elif kind == 'cmt':
            for orig, norm in looks_like_paths(val, topdirs, known_ext):
                refs.append(Ref(line, norm, 'comentario', orig=orig))
    return refs


MTL_TEX = re.compile(r'^\s*(map_[A-Za-z_]+|bump|decal|disp|refl)\s+(?:-\S+(?:\s+\S+)*?\s+)?(\S.*?)\s*$')


def refs_from_text(text, relpath, topdirs, known_ext):
    """Archivos de texto que no son r3: .obj/.mtl con directivas, y el resto por palabras."""
    refs = []
    ext = relpath.rsplit('.', 1)[-1].lower() if '.' in relpath else ''
    fdir = os.path.dirname(relpath)
    for n, ln in enumerate(text.split('\n'), 1):
        s = ln.strip()
        if not s or s.startswith(('#', '//')) and ext in ('obj', 'mtl'):
            continue
        if ext in ('obj', 'mtl'):
            if s.lower().startswith('mtllib'):
                for name in s.split(None, 1)[1:]:
                    refs.append(Ref(n, name.strip(), 'mtllib', fdir))
            else:
                m = MTL_TEX.match(s)
                if m:
                    refs.append(Ref(n, m.group(2), 'textura', fdir))
            continue
        for orig, norm in looks_like_paths(s, topdirs, known_ext):
            refs.append(Ref(n, norm, 'texto', orig=orig))
    return refs


def read_obj_mtllib(path, relpath):
    """Un .obj puede ser enorme: solo se leen las lineas mtllib."""
    refs = []
    fdir = os.path.dirname(relpath)
    try:
        with open(path, 'rb') as fh:
            for n, raw in enumerate(fh, 1):
                if raw[:6].lower() == b'mtllib':
                    s = raw.decode('latin-1').strip()
                    for name in s.split(None, 1)[1:]:
                        refs.append(Ref(n, name.strip(), 'mtllib', fdir))
                elif n > 50 and raw[:2] in (b'v ', b'vt', b'vn', b'f '):
                    break           # ya empezo la geometria
    except (OSError, IOError):
        pass
    return refs


# ----------------------------------------------------------------------------
# comprobacion

def normalize(path):
    """'a/./b/../c' -> 'a/c' ; None si sale de la raiz."""
    out = []
    for p in path.replace('\\', '/').split('/'):
        if p in ('', '.'):
            continue
        if p == '..':
            if not out:
                return None
            out.pop()
        else:
            out.append(p)
    return '/'.join(out)


def candidates(ref, srcdir):
    """Rutas a probar (en orden) para una referencia."""
    t = ref.text.replace('\\', '/')
    wrote_backslash = '\\' in ref.orig
    out = []
    if ref.kind == 'include' and t.startswith('.'):
        # r3: ^./x es relativo a la carpeta del programa; se prueba la del archivo
        out.append(normalize(srcdir + '/' + t) if srcdir else normalize(t))
    elif ref.kind in ('mtllib', 'textura'):
        out.append(normalize((ref.base + '/' + t) if ref.base else t))
        out.append(normalize(t))
    else:
        out.append(normalize(t))
        if t.startswith('./'):
            out.append(normalize((srcdir + '/' + t[2:]) if srcdir else t))
    seen = []
    for c in out:
        if c is not None and c not in seen:
            seen.append(c)
    return seen, wrote_backslash


def check(idx, root, scan_ext, topdirs, known_ext, with_comments, only_files=None,
          exclude=()):
    findings = []           # discrepancias de mayuscula / minuscula
    backslash = []          # rutas con \ que existen con /
    ambiguous = []
    missing = []
    nscanned = 0
    nrefs = 0

    for relpath in sorted(idx.files):
        ext = relpath.rsplit('.', 1)[-1].lower() if '.' in os.path.basename(relpath) else ''
        if ext not in scan_ext:
            continue
        if only_files is not None and relpath not in only_files:
            continue
        if any(relpath == e or relpath.startswith(e.rstrip('/') + '/') for e in exclude):
            continue
        full = os.path.join(root, relpath.replace('/', os.sep))
        if not os.path.isfile(full):
            continue            # (modo --list sin los archivos)
        if ext == 'obj':
            refs = read_obj_mtllib(full, relpath)
        else:
            text = read_text(full)
            if text is None:
                continue
            if ext in R3_EXT:
                refs = refs_from_r3(text, topdirs, known_ext, with_comments)
            else:
                refs = refs_from_text(text, relpath, topdirs, known_ext)
        nscanned += 1
        srcdir = os.path.dirname(relpath)
        for ref in refs:
            nrefs += 1
            cands, bs = candidates(ref, srcdir)
            best = None
            for c in cands:
                if not c:
                    continue
                want_dir = ref.text.endswith('/')
                st, real, diffs, extra = idx.resolve(c, want_dir)
                if st in ('ok', 'case'):
                    best = (st, c, real, diffs, extra)
                    break
                if best is None or (best[0] == 'missing' and st == 'ambiguous'):
                    best = (st, c, real, diffs, extra)
            if best is None:
                continue
            st, c, real, diffs, extra = best
            item = dict(file=relpath, line=ref.line, kind=ref.kind, written=ref.orig)
            if st == 'ok':
                if bs:
                    item['real'] = real
                    backslash.append(item)
            elif st == 'case':
                item['real'] = real + ('/' if ref.text.endswith('/') else '')
                item['written_norm'] = c
                item['diffs'] = diffs
                item['backslash'] = bs
                findings.append(item)
            elif st == 'ambiguous':
                item['options'] = extra
                ambiguous.append(item)
            else:
                item['where'] = extra
                missing.append(item)
    return dict(findings=findings, backslash=backslash, ambiguous=ambiguous,
                missing=missing, nscanned=nscanned, nrefs=nrefs)


# ----------------------------------------------------------------------------
# informe

def fmt_diffs(diffs):
    return ', '.join('"%s" -> "%s"' % (a, b) for a, b in diffs)


def report(res, idx, args, out=sys.stdout):
    w = out.write
    findings = res['findings']
    groups = OrderedDict()
    if args.by_file:
        for it in sorted(findings, key=lambda x: (x['file'], x['line'])):
            groups.setdefault(it['file'], []).append(it)
        w('DISCREPANCIAS DE MAYUSCULAS / MINUSCULAS (por archivo que referencia)\n')
        w('=' * 72 + '\n')
        for f, items in groups.items():
            w('\n%s  (%d)\n' % (f, len(items)))
            for it in items:
                w('  linea %-5d %-9s  %s\n' % (it['line'], it['kind'], it['written']))
                w('  %-15s  real: %s\n' % ('', it['real']))
                w('  %-15s  cambia: %s\n' % ('', fmt_diffs(it['diffs'])))
    else:
        for it in sorted(findings, key=lambda x: (x['real'], x['written'], x['file'], x['line'])):
            groups.setdefault((it['written'], it['real'], tuple(it['diffs'])), []).append(it)
        w('DISCREPANCIAS DE MAYUSCULAS / MINUSCULAS\n')
        w('=' * 72 + '\n')
        for n, ((wr, real, diffs), items) in enumerate(groups.items(), 1):
            w('\n[%d] escrito : %s\n' % (n, wr))
            w('    real    : %s\n' % real)
            w('    difiere : %s\n' % fmt_diffs(diffs))
            w('    usado en (%d):\n' % len(items))
            for it in items:
                w('        %s:%d   (%s)\n' % (it['file'], it['line'], it['kind']))

    if res['ambiguous']:
        w('\nAMBIGUAS (hay varios archivos que solo difieren en mayusculas)\n')
        w('-' * 72 + '\n')
        for it in res['ambiguous']:
            w('  %s:%d  %s   -> posibles: %s\n' % (it['file'], it['line'],
                                                  it['written'], ', '.join(it['options'])))

    if res['backslash']:
        w('\nRUTAS CON "\\" (estilo Windows; en Linux/Haiku hay que usar "/")\n')
        w('-' * 72 + '\n')
        for it in res['backslash']:
            w('  %s:%d  %s   -> %s\n' % (it['file'], it['line'], it['written'], it['real']))

    if args.missing and res['missing']:
        w('\nNO ENCUENTRO (ni con otra capitalizacion; pueden ser archivos que se '
          'generan o dependen de variables)\n')
        w('-' * 72 + '\n')
        for it in sorted(res['missing'], key=lambda x: (x['file'], x['line'])):
            cur, name = it['where']
            w('  %s:%d  %s   (falta "%s" en "%s")\n' % (it['file'], it['line'],
                                                       it['written'], name, cur or '.'))

    coll = idx.case_collisions()
    if coll:
        w('\nARCHIVOS QUE SOLO DIFIEREN EN MAYUSCULAS (chocan en Windows y Mac)\n')
        w('-' * 72 + '\n')
        for names in coll:
            w('  ' + '   |   '.join(names) + '\n')

    w('\n' + '=' * 72 + '\n')
    w('Archivos revisados: %d   referencias analizadas: %d\n' % (res['nscanned'], res['nrefs']))
    w('Discrepancias de mayusculas: %d en %d archivos (%d nombres distintos)\n' % (
        len(findings), len(set(i['file'] for i in findings)),
        len(set((i['written'], i['real']) for i in findings))))
    if res['ambiguous']:
        w('Ambiguas: %d\n' % len(res['ambiguous']))
    if res['backslash']:
        w('Con barra invertida: %d\n' % len(res['backslash']))
    if not args.missing:
        w('No encontradas (ver con --missing): %d\n' % len(res['missing']))


def main():
    ap = argparse.ArgumentParser(
        description='Busca referencias a archivos cuyo nombre no coincide en '
                    'mayusculas/minusculas con el nombre real (Windows -> Linux/Haiku).')
    ap.add_argument('--root', default='.', help='raiz del proyecto (por defecto: carpeta actual)')
    ap.add_argument('--list', metavar='ARCHIVO',
                    help='lista de archivos reales (salida de "find . -type f") en vez de '
                         'recorrer el disco; los archivos a revisar se leen desde --root')
    ap.add_argument('--by-file', action='store_true',
                    help='agrupar por archivo que referencia (por defecto: por nombre mal escrito)')
    ap.add_argument('--missing', action='store_true',
                    help='mostrar tambien las referencias que no existen ni con otra capitalizacion')
    ap.add_argument('--comments', action='store_true',
                    help='revisar tambien las rutas dentro de comentarios | de codigo r3')
    ap.add_argument('--ext', metavar='LISTA',
                    help='extensiones a revisar, separadas por coma (por defecto: %s)'
                         % ','.join(SCAN_EXT))
    ap.add_argument('--only', metavar='RUTA', action='append', default=[],
                    help='revisar solo este archivo o carpeta (se puede repetir)')
    ap.add_argument('--exclude', metavar='RUTA', action='append', default=[],
                    help='no revisar este archivo o carpeta (se puede repetir)')
    ap.add_argument('--json', action='store_true', help='salida en JSON')
    args = ap.parse_args()

    root = args.root
    if args.list:
        idx = build_index_from_list(args.list)
    else:
        if not os.path.isdir(root):
            sys.exit('chkcase: no existe la carpeta %s' % root)
        idx = build_index_from_disk(root)
    if not idx.files:
        sys.exit('chkcase: no hay archivos (revisa --root / --list)')

    scan_ext = set(e.strip().lower().lstrip('.') for e in
                   (args.ext.split(',') if args.ext else SCAN_EXT))
    topdirs = set(idx.children.get('', {}).keys())
    topdirs = set(d for d, k in idx.children.get('', {}).items() if k == 'd')
    known_ext = set(KNOWN_EXT)
    for f in idx.files:
        b = os.path.basename(f)
        if '.' in b[1:]:
            known_ext.add(b.rsplit('.', 1)[-1].lower())

    only = None
    if args.only:
        only = set()
        for o in args.only:
            o = normalize(o) or ''
            for f in idx.files:
                if f == o or f.startswith(o.rstrip('/') + '/'):
                    only.add(f)

    res = check(idx, root, scan_ext, topdirs, known_ext, args.comments, only, args.exclude)

    if args.json:
        res = dict(res)
        res['case_collisions'] = idx.case_collisions()
        json.dump(res, sys.stdout, indent=1, ensure_ascii=False)
        sys.stdout.write('\n')
    else:
        report(res, idx, args)
    bad = res['findings'] or res['ambiguous'] or res['backslash']
    sys.exit(1 if bad else 0)


if __name__ == '__main__':
    main()
