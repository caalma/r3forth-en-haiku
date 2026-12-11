^r3/lib/console.r3
^r3/lib/sdl2gfx.r3
^r3/lib/sdl2mixer.r3

| audiodiag.r3 - diagnostico del audio de supermix.r3 (fxdemo, etc)
| Hace paso a paso lo que hace sminit y dice que anda y que no. Mirar la terminal.
| [1] reproduce el sminit ORIGINAL (si el id sale 0, ahi esta el problema); [2] abre sin el mixer.
| Cada prueba toca un tono (cuadrada ~690 Hz) y muestra como baja la cola de audio:
| si la cola NO baja, el dispositivo no esta consumiendo datos.

#getdriver
#tone * 8192

:sq | n -- dword		| onda cuadrada, 32 frames por semiperiodo
	5 >> 1 and 1? ( drop $e0c0e0c0 ; ) drop $1f401f40 ;

:mktone | --
	'tone >b 2048 ( 1? 1- dup sq db!+ ) drop ;

:err | --
	SDL_GetError dup c@ 0? ( 2drop "  (sin error de SDL)" .println ; ) drop
	"  error de SDL: [%s]" .println ;

:driver | --
	getdriver sys0 1? ( "  driver de audio: %s" .println ; ) drop
	"  driver de audio: (ninguno)" .println ;

#aspec * 32
#adev

:opendev | -- id	| igual que sminit
	44100	'aspec 0 + d!
	$8010	'aspec 4 + w!
	2		'aspec 6 + c!
	2048	'aspec 8 + w!
	0		'aspec 16 + !
	0 0 'aspec 0 0 SDL_OpenAudioDevice ;

:playtest | id --
	dup 0 SDL_PauseAudioDevice
	mktone
	3 ( 1? 1- over 'tone 8192 SDL_QueueAudio ) drop
	"  tono en cola (3 bloques de 8192 bytes), cola cada 250 ms:" .println
	8 ( 1? 1- over SDL_GetQueuedAudioSize "    cola=%d" .println 250 ms ) drop
	drop ;

:t1
	"[1] igual que supermix: Mix abierto (al cargar la libreria) + SDL_OpenAudioDevice" .println
	opendev dup 'adev !
	"  id de dispositivo: %d  (0 = fallo)" .println
	adev 0? ( drop err ; ) drop
	adev playtest
	"  cerrando el dispositivo..." .println
	adev SDL_CloseAudioDevice
	"  cerrado" .println ;

:t2
	"[2] sin Mix: Mix_CloseAudio y luego SDL_OpenAudioDevice solo" .println
	Mix_CloseAudio Mix_CloseAudio Mix_CloseAudio	| el mixer cuenta las aperturas
	"  Mix_CloseAudio hecho" .println
	opendev dup 'adev !
	"  id de dispositivo: %d  (0 = fallo)" .println
	adev 0? ( drop err ; ) drop
	adev playtest
	"  cerrando el dispositivo..." .println
	adev SDL_CloseAudioDevice
	"  cerrado" .println ;

: 
	"libSDL2-2.0.so.0" loadlib "SDL_GetCurrentAudioDriver" getproc 'getdriver !
	"audiodiag" 320 200 SDLinit
	"SDL iniciado (video + audio, como fxdemo)" .println
	driver
	err
	.cr t1
	.cr t2
	.cr "antes de SDLquit (si se cuelga aca, el cierre de SDL es el problema)" .println
	SDLquit
	"SDLquit termino bien" .println ;
