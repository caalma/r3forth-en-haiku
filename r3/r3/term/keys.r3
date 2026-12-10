^r3/lib/console.r3

| Key sniffer: shows the bytes of every key, in the order they arrive from the terminal
| (1B = ESC). Useful to see what a terminal sends for the arrows, Home, End, F1..F12 ...
| ESC (alone) to exit.

:bytes | key --
	( 1? dup $ff and "%h " .print 8 >> ) drop .cr ;

:main
	"Key sniffer - press keys, ESC to exit" .println .cr
	( getch $1b <>? bytes ) drop ;

: main ;
