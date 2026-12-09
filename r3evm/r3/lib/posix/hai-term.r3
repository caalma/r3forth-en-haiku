
| console words Haiku
| Adaptacion inicial para Haiku OS
| Basado en posix/lin-term.r3

^r3/lib/posix/posix.r3
^r3/lib/mem.r3
^r3/lib/parse.r3

::type 1 -rot libc-write drop ;

#sterm * 64
#twork * 30
#flgs * 8


| Haiku termios:
| c_iflag       0  (uint16)
| c_ispeed      2
| c_oflag       4
| c_ospeed      6
| c_cflag       8
| c_ispeed_high 10
| c_lflag       12
| c_ospeed_high 14
| c_line        16
| padding       17-18
| c_cc          19 (11 bytes)
| sizeof        30

::__.reterm | --
    | Guardar la configuracion original
    0 'sterm libc-tcgetattr

    | Copiar los 30 bytes originales al area de trabajo
    twork 'sterm 30 cmove

    | c_iflag: desactivar BRKINT, INPCK, ISTRIP, ICRNL, IXON
    twork w@ $FACD and twork w!

    | c_oflag: desactivar OPOST
    twork 4 + w@ $FFFE and twork 4 + w!

    | c_cflag: habilitar CS8
    twork 8 + w@ $20 or twork 8 + w!

    | c_lflag: desactivar ISIG, ICANON, ECHO
    twork 12 + w@ $FFF4 and twork 12 + w!

    | c_cc[2] = VERASE = 127
    127 twork 21 + c!

    | c_cc[4] = VMIN = 0
    0 twork 23 + c!

    | c_cc[5] = VTIME = 1
    1 twork 24 + c!

    | Aplicar configuracion: TCSANOW = 1 en Haiku
    0 1 'twork libc-tcsetattr
    ;

::____.reterm | --
  0 'sterm libc-tcgetattr
  'twork 'sterm 30 cmove
  | 'sterm w@ drop
;


::.reterm | --
   0 'sterm libc-tcgetattr
   'twork 'sterm 30 cmove
	    'twork w@ $FACD and 'twork w!
	        'twork 4 + w@ $FFFE and 'twork 4 + w!
		    'twork 8 + w@ $20 or 'twork 8 + w!
		        'twork 12 + w@ $FFF4 and 'twork 12 + w!
			    127 'twork 21 + c!
			        0 'twork 23 + c!
				    1 'twork 24 + c!
				        0 1 'twork libc-tcsetattr
					    ;


#showc ( $1B $5B $3f $32 $35 $68 )

::.free | --
    'showc 6 type

    | Restaurar los 30 bytes originales
    0 1 'sterm libc-tcsetattr
    ;

|------- Console Information -------

##rows ##cols
#prevrc 0

::.getterminfo | --
   1 $800c 'flgs libc-ioctl
   'flgs w@ 'rows !
   'flgs 2 + w@ 'cols ! ;
		
#ret
	       
:.getrc rows 16 << cols or ;

|------- Resize Detection -------

#on-resize 0

:.checksize | -- evt
    on-resize 0? ( ; )
    .getterminfo
    .getrc prevrc =? ( 2drop 0 ; ) 'prevrc !
    ex 4 ;

::.onresize | 'callback --
    'on-resize !
    ;

|------- Keyboard Input -------

#bufferin * 16

:buffin | -- len
    0 'bufferin 2dup ! 16 libc-read ;

#tv 0 0
#fds 0 0

::kbhit
    1 'fds 2dup ! 0 0 'tv libc-select ;

::inkey | -- key
    kbhit 0? ( ; ) drop
    buffin drop
    bufferin ;

|------- Event System -------

##evtmx ##evtmy
##evtmb
##evtmw

::evtmxy evtmx evtmy ;

:btnmap
    dup 1 and over 2 and 1 << or swap 4 and 1 >> or ;

:dnbtn
    $40 and? ( $1 and 2* 1- neg 'evtmw ! ; )
    $20 and? ( $3 and 3 =? ( 0 'evtmb ! ) drop ; )
    $3 and 1 swap << btnmap
    evtmb or 'evtmb ! ;

:upbtn
    $40 and? ( $1 and 2* 1- 'evtmw ! ; )
    $3 and 1 swap << btnmap not
    evtmb and 'evtmb ! ;

:check6 | -- button x y
    0 'evtmw !
    'bufferin 3 +
    getnro swap 1+
    getnro 'evtmx ! 1+
    getnro 'evtmy !
    c@
    $20 nand? ( drop dnbtn ; )
    drop upbtn ;

::inevt | -- type
    kbhit 0? ( drop .checksize ; ) drop
    buffin
    6 >? ( drop
        bufferin $ffffff and
        $3c5b1b =? ( drop check6 2 ; )
        ) drop
    1 ;

::getevt | -- type
    ( inevt 0? drop 10 ms ) ;

::evtkey | -- key
    bufferin ;

#enable_sgr ( $1B $5B $3F $31 $30 $30 $36 $68 )
#enable_1002 ( $1B $5B $3F $31 $30 $30 $33 $68 )
#disable_sgr ( $1B $5B $3F $31 $30 $30 $36 $6C )
#disable_1002 ( $1B $5B $3F $31 $30 $30 $33 $6C )

::.enable-mouse
    'enable_1002 8 type
    'enable_sgr 8 type
    ;

::.disable-mouse
    'disable_sgr 8 type
    'disable_1002 8 type
    ;

:
    .reterm
    .getterminfo
    .getrc 'prevrc !
    ;
