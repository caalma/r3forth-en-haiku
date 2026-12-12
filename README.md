# R3forth on HAIKU

This is an **alternative** and **provisional** version of R3forth for use on the HAIKU operating system. Files required for other operating systems have been removed from this version.

The R3forth software and the virtual machine (r3evm) were created by Pablo Hugo Reda, and their official repositories are:
+ https://github.com/phreda4/r3
+ https://github.com/phreda4/r3evm

# Requirements
```bash
pkgman install sdl2_image sdl2_ttf sdl2_mixer sdl2_gfx nasm -y
```
# Usage

The r3forth virtual machine and the debug build are compiled from the `r3evm` folder using `make` and `make debug`.

Applications written in R3forth must currently be launched from the `r3` folder with `r3hai` and the path to the r3 file. For example: `r3hai r3/term/torus.r3`.

They can also be compiled using the `compile.sh` script. For example: `compile.sh r3/demo/lorenz3d.r3`.

---

# What works
+ Almost all terminal-based programs.
+ Almost all SDL2 programs.
+ Almost all OpenGL programs.
+ Native compilation using NASM.
+ Reading system file lists.
+ main.r3
+ Animations.
+ r3dv programs (though very slow, as some OpenGL functions must be recreated).
+ Sound synthesis.

# What does not yet work
+ Full integration with native OpenGL.
+ There are some warnings during the compilation of r3.cpp and r3d.cpp.
+ r3haid – it compiles, but fails during execution.

# TODO
+ Make a complete, detailed list of the working software.
+ Fix the parts that don't work.
