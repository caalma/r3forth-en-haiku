^r3/lib/console.r3
^r3/lib/sdl2.r3
^r3/lib/sdl2gl.r3

| gldiag.r3 - diagnostico de OpenGL para r3dv (renderlib.r3 pide OpenGL 4.4/4.5)
| Crea la ventana igual que los demos (GLini), muestra la version, que funciones de GL
| existen y si compilan shaders de distintas versiones GLSL. Mirar la terminal.

#getctx
#tid 0
#fid 0
#srcp 0
#st 0
#shlog * 1024

:chk | "function" --	; SDL_GL_GetProcAddress y glproc (SDL + tabla de Mesa)
	dup SDL_GL_GetProcAddress 1? ( drop
		"  ok      %s" .println ; ) drop
	dup glproc 1? ( drop
		"  ok (solo por glproc, no por SDL)  %s" .println ; ) drop
	"  FALTA   %s" .println ;

:trysh | "source" "title" --
	.println
	'srcp !
	$8B30 glCreateShader
	dup 1 'srcp 0 glShaderSource
	dup glCompileShader
	dup $8B81 'st glGetShaderiv
	st 1 =? ( drop glDeleteShader "    compila" .println ; ) drop
	0 'shlog c!
	dup 1000 0 'shlog glGetShaderInfoLog
	glDeleteShader
	"    NO compila:" .println
	'shlog .println ;

:main
	.cr
	"libSDL2-2.0.so.0" loadlib "SDL_GL_GetCurrentContext" getproc 'getctx !
	"gldiag" 640 480 GLini
	getctx sys0 0? ( drop 
		"NO se pudo crear el contexto OpenGL:" .println
		SDL_GetError "  [%s]" .println
		.cr GLend ; ) drop
	"Contexto creado. Datos del driver:" .println
	"  vendor / renderer / version / glsl:" .println
	glInfo
	.cr
	"Funciones de OpenGL que usa r3dv:" .println
	glapiaddr "  _glapi_get_proc_address encontrada en: %d (0 = en ninguna)" .println
	"glClipControl" chk
	"glCreateTextures" chk
	"glTextureStorage2D" chk
	"glNamedBufferSubData" chk
	"glNamedBufferStorage" chk
	"glBufferStorage" chk
	"glBindTextureUnit" chk
	"glBindBufferBase" chk
	"glGenerateMipmap" chk
	"glObjectLabel" chk
	"glDispatchCompute" chk
	"glMemoryBarrier" chk
	"glTexStorage2D" chk
	"glGetIntegerv" chk
	.cr
	"Prueba de las funciones DSA de renderlib (nativas o emuladas):" .println
	$0DE1 1 'tid glCreateTextures
	tid "  glCreateTextures: id=%d (debe ser > 0)" .println
	tid 1 $8058 64 64 glTextureStorage2D
	tid $2801 $2601 glTextureParameteri
	1 'fid glCreateFramebuffers
	fid "  glCreateFramebuffers: id=%d (debe ser > 0)" .println
	fid $8CE0 tid 0 glNamedFramebufferTexture
	glGetError "  glGetError tras las pruebas: %d (debe ser 0)" .println
	.cr
	"Compilacion de shaders (fragment):" .println
	"#version 330 core
out vec4 c;
void main(){ c = vec4(1.0); }
" "  #version 330 core" trysh
	"#version 400 core
out vec4 c;
void main(){ c = vec4(1.0); }
" "  #version 400 core" trysh
	"#version 420 core
layout(binding = 0) uniform sampler2D t;
out vec4 c;
void main(){ c = texture(t, vec2(0.5)); }
" "  #version 420 core con layout(binding=0)" trysh
	"#version 430 core
layout(std430, binding = 0) buffer B { float v[]; };
out vec4 c;
void main(){ c = vec4(v[0]); }
" "  #version 430 core con SSBO (std430)" trysh
	"#version 440 core
layout(binding = 0) uniform sampler2D t;
out vec4 c;
void main(){ c = texture(t, vec2(0.5)); }
" "  #version 440 core (el que usa renderlib.r3)" trysh
	"#version 450 core
out vec4 c;
void main(){ c = vec4(1.0); }
" "  #version 450 core" trysh
	.cr
	"fin del diagnostico" .println
	GLend ;

: main ;
