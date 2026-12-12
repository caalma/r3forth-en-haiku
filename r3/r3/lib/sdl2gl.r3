| OpenGL Interface for r3forth via SDL2
| PHREDA 2024-2026
^r3/lib/sdl2.r3
^r3/lib/sdl2gl-const.r3

#SDL_context

| --- System Variable Declarations ---
#sys-glClearBufferfv
#sys-glCreateProgram #sys-glCreateShader #sys-glShaderSource #sys-glCompileShader
#sys-glGetShaderiv #sys-glAttachShader #sys-glGetProgramiv #sys-glGetAttribLocation
#sys-glClearColor #sys-glGenBuffers #sys-glBindBuffer #sys-glBindRenderbuffer
#sys-glBufferData #sys-glBufferSubData #sys-glGetTexImage #sys-glMapBuffer
#sys-glUnmapBuffer #sys-glGetUniformBlockIndex #sys-glUniformBlockBinding
#sys-glBindBufferBase #sys-glUseProgram #sys-glValidateProgram #sys-glEnableVertexAttribArray
#sys-glVertexAttribPointer #sys-glVertexAttribIPointer #sys-glDisableVertexAttribArray
#sys-glDeleteProgram #sys-glIsProgram #sys-glIsShader #sys-glGenVertexArrays
#sys-glBindVertexArray #sys-glGetShaderInfoLog #sys-glGetProgramInfoLog
#sys-glBindFragDataLocation #sys-glLinkProgram #sys-glActiveTexture #sys-glBindTexture
#sys-glTexImage2D #sys-glUniform1i #sys-glUniform1ui #sys-glTexParameteri #sys-glTexSubImage2D
#sys-glEnable #sys-glDisable #sys-glDepthFunc #sys-glBlendFunc #sys-glDetachShader
#sys-glDeleteShader #sys-glDeleteTextures #sys-glDeleteBuffers #sys-glDeleteVertexArrays
#sys-glViewport #sys-glScissor #sys-glVertexPointer #sys-glClear #sys-glDrawElements
#sys-glDrawElementsInstanced #sys-glDrawArrays #sys-glDrawArraysInstanced
#sys-glGenTextures #sys-glGetError #sys-glGetString #sys-glBegin #sys-glEnd
#sys-glColor4ubv #sys-glVertex3fv #sys-glTexCoord2fv #sys-glVertex2fv
#sys-glGetUniformLocation #sys-glUniform1iv #sys-glUniform2iv #sys-glUniform3iv
#sys-glUniform4iv #sys-glUniform1fv #sys-glUniform2fv #sys-glUniform3fv
#sys-glUniform4fv #sys-glUniformMatrix4fv #sys-glUniformMatrix3fv
#sys-glVertexAttrib1fv #sys-glVertexAttrib2fv #sys-glVertexAttrib3fv #sys-glVertexAttrib4fv 
#sys-glVertexAttribDivisor #sys-glBindAttribLocation #sys-glGenFramebuffers 
#sys-glTexParameterfv #sys-glBindFramebuffer #sys-glFramebufferTexture2D 
#sys-glDrawBuffer #sys-glReadBuffer #sys-glPixelStorei #sys-glRenderbufferStorage
#sys-glFramebufferRenderbuffer #sys-glGenRenderbuffers #sys-glGenQueries 
#sys-glDeleteQueries #sys-glBeginQuery #sys-glEndQuery #sys-glGetQueryObjectuiv 
#sys-glFenceSync #sys-glClientWaitSync #sys-glDeleteSync #sys-glBufferStorage #sys-glMapBufferRange
#sys-glClearNamedFramebufferfv
#sys-glCreateFramebuffers
#sys-glCreateTextures
#sys-glTextureStorage2D
#sys-glTextureParameteri
#sys-glNamedFramebufferTexture
#sys-glCheckNamedFramebufferStatus
#sys-glNamedFramebufferDrawBuffers
#sys-glCreateVertexArrays
#sys-glCreateBuffers
#sys-glNamedBufferStorage
#sys-glNamedBufferSubData
#sys-glVertexArrayVertexBuffer
#sys-glVertexArrayElementBuffer
#sys-glEnableVertexArrayAttrib
#sys-glVertexArrayAttribFormat
#sys-glVertexArrayAttribBinding
#sys-glBindTextures
#sys-glProgramUniform1i
#sys-glBindBufferRange
#sys-glVertexAttribFormat
#sys-glVertexAttribBinding
#sys-glVertexBindingDivisor
#sys-glColorMask
#sys-glDepthMask
#sys-glCullFace
#sys-glFrontFace
#sys-glBlitFramebuffer
#sys-glDrawBuffers
#sys-glCheckFramebufferStatus
#sys-glDeleteRenderbuffers
#sys-glClearDepth
#sys-glDebugMessageCallback
#sys-glDebugMessageControl
#sys-glGetBufferSubData
#sys-glUniform1f
#sys-glUniform2f
#sys-glUniform3f
#sys-glUniform4f
#sys-glTexImage1D
#sys-glObjectLabel
#sys-glDeleteFramebuffers
#sys-glGenerateMipmap
#sys-glClipControl
#sys-glGetIntegerv #sys-glTexStorage2D #sys-glapi

| --- API Wrappers ---
::glClearBufferfv sys-glClearBufferfv sys3 drop ;

::glCreateProgram sys-glCreateProgram sys0 ;
::glCreateShader sys-glCreateShader sys1 ;
::glShaderSource sys-glShaderSource sys4 drop ;
::glCompileShader sys-glCompileShader sys1 drop ;
::glGetShaderiv sys-glGetShaderiv sys3 drop ;
::glAttachShader sys-glAttachShader sys2 drop ;
::glGetProgramiv sys-glGetProgramiv sys3 drop ;
::glGetAttribLocation sys-glGetAttribLocation sys2 ;
::glClearColor sys-glClearColor sys4 drop ;
::glGenBuffers sys-glGenBuffers sys2 drop ;
::glBindBuffer sys-glBindBuffer sys2 drop ;
::glBindRenderbuffer sys-glBindRenderbuffer sys2 drop ;
::glBufferData sys-glBufferData sys4 drop ;
::glBufferSubData sys-glBufferSubData sys4 drop ;
::glGetTexImage sys-glGetTexImage sys5 drop ;

::glMapBuffer sys-glMapBuffer sys2 ;
::glUnmapBuffer sys-glUnmapBuffer sys1 drop ;
::glGetUniformBlockIndex sys-glGetUniformBlockIndex sys2 ;
::glUniformBlockBinding sys-glUniformBlockBinding sys3 drop ;
::glBindBufferBase sys-glBindBufferBase sys3 drop ;

::glClear sys-glClear sys1 drop ;
::glUseProgram sys-glUseProgram sys1 drop ;
::glValidateProgram sys-glValidateProgram sys1 drop ;
::glEnableVertexAttribArray sys-glEnableVertexAttribArray sys1 drop ;
::glVertexAttribPointer sys-glVertexAttribPointer sys6 drop ;
::glVertexAttribIPointer sys-glVertexAttribIPointer sys5 drop ;
::glDrawElements sys-glDrawElements sys4 drop ;
::glDrawElementsInstanced sys-glDrawElementsInstanced sys5 drop ;
::glDrawArrays sys-glDrawArrays sys3 drop ;
::glDrawArraysInstanced sys-glDrawArraysInstanced sys4 drop ;

::glDisableVertexAttribArray sys-glDisableVertexAttribArray sys1 drop ;
::glDeleteProgram sys-glDeleteProgram sys1 drop ;
::glIsProgram sys-glIsProgram sys1 ;
::glIsShader sys-glIsShader sys1 ;
::glGenVertexArrays sys-glGenVertexArrays sys2 drop ;
::glBindVertexArray sys-glBindVertexArray sys1 drop ;
::glGetShaderInfoLog sys-glGetShaderInfoLog sys4 drop ;
::glGetProgramInfoLog sys-glGetProgramInfoLog sys4 drop ;
::glBindFragDataLocation sys-glBindFragDataLocation sys3 drop ;
::glLinkProgram sys-glLinkProgram sys1 drop ;
::glGenTextures sys-glGenTextures sys2 drop ;
::glActiveTexture sys-glActiveTexture sys1 drop ;
::glBindTexture sys-glBindTexture sys2 drop ;
::glTexImage2D sys-glTexImage2D sys9 drop ;
::glUniform1i sys-glUniform1i sys2 drop ;
::glUniform1ui sys-glUniform1ui sys2 drop ;
::glTexParameteri sys-glTexParameteri sys3 drop ;
::glTexSubImage2D sys-glTexSubImage2D sys9 drop ;
::glEnable sys-glEnable sys1 drop ;
::glDisable sys-glDisable sys1 drop ;
::glBlendFunc sys-glBlendFunc sys2 drop ;
::glDepthFunc sys-glDepthFunc sys1 drop ;
::glDetachShader sys-glDetachShader sys2 drop ;
::glDeleteShader sys-glDeleteShader sys1 drop ;
::glDeleteTextures sys-glDeleteTextures sys2 drop ;
::glDeleteBuffers sys-glDeleteBuffers sys2 drop ;
::glDeleteVertexArrays sys-glDeleteVertexArrays sys2 drop ;

::glGetError sys-glGetError sys0 ;
::glGetString sys-glGetString sys1 ;
::glViewport sys-glViewport sys4 drop ;
::glScissor sys-glScissor sys4 drop ;
::glVertexPointer sys-glVertexPointer sys4 drop ;

::glBegin sys-glBegin sys1 drop ;
::glEnd sys-glEnd sys0 drop ;
::glColor4ubv sys-glColor4ubv sys1 drop ;
::glVertex3fv sys-glVertex3fv sys1 drop ;
::glTexCoord2fv sys-glTexCoord2fv sys1 drop ;
::glVertex2fv sys-glVertex2fv sys1 drop ;

::glGetUniformLocation sys-glGetUniformLocation sys2 ;
::glUniform1iv sys-glUniform1iv sys3 drop ;
::glUniform2iv sys-glUniform2iv sys3 drop ;
::glUniform3iv sys-glUniform3iv sys3 drop ;
::glUniform4iv sys-glUniform4iv sys3 drop ;
::glUniform1fv sys-glUniform1fv sys3 drop ;
::glUniform2fv sys-glUniform2fv sys3 drop ;
::glUniform3fv sys-glUniform3fv sys3 drop ;
::glUniform4fv sys-glUniform4fv sys3 drop ;
::glVertexAttribDivisor sys-glVertexAttribDivisor sys2 drop ;
::glUniformMatrix4fv sys-glUniformMatrix4fv sys4 drop ;
::glUniformMatrix3fv sys-glUniformMatrix3fv sys4 drop ;
::glVertexAttrib1fv sys-glVertexAttrib1fv sys2 drop ;
::glVertexAttrib2fv sys-glVertexAttrib2fv sys2 drop ;
::glVertexAttrib3fv sys-glVertexAttrib3fv sys2 drop ;
::glVertexAttrib4fv sys-glVertexAttrib4fv sys2 drop ;
::glBindAttribLocation sys-glBindAttribLocation sys3 drop ;

::glGenFramebuffers sys-glGenFramebuffers sys2 drop ;
::glTexParameterfv sys-glTexParameterfv sys3 drop ;
::glBindFramebuffer sys-glBindFramebuffer sys2 drop ;
::glFramebufferTexture2D sys-glFramebufferTexture2D sys5 drop ;
::glDrawBuffer sys-glDrawBuffer sys1 drop ;
::glReadBuffer sys-glReadBuffer sys1 drop ;
::glPixelStorei sys-glPixelStorei sys2 drop ;
::glRenderbufferStorage sys-glRenderbufferStorage sys4 drop ;
::glFramebufferRenderbuffer sys-glFramebufferRenderbuffer sys4 drop ;
::glGenRenderbuffers sys-glGenRenderbuffers sys2 drop ;

::glGenQueries sys-glGenQueries sys2 drop ;
::glDeleteQueries sys-glDeleteQueries sys2 drop ;
::glBeginQuery sys-glBeginQuery sys2 drop ;
::glEndQuery sys-glEndQuery sys1 drop ;
::glGetQueryObjectuiv sys-glGetQueryObjectuiv sys3 drop ;
::glFenceSync sys-glFenceSync sys2 ;
::glClientWaitSync sys-glClientWaitSync sys4 ;
::glDeleteSync sys-glDeleteSync sys1 drop ;
::glBufferStorage sys-glBufferStorage sys4 drop ;
::glMapBufferRange sys-glMapBufferRange sys4 ;

::glClearNamedFramebufferfv sys-glClearNamedFramebufferfv sys4 drop ;
| ================================================================
| Haiku: SDL_GL_GetProcAddress only finds the symbols that libGL.so exports, and the functions of OpenGL 4.5
| (glCreateTextures, glClipControl ...) are not there although the driver (Mesa) has them. glproc asks SDL first
| and then _glapi_get_proc_address (the function table of Mesa) in the libraries where it can be.
| If a function is still missing the DSA ones used by r3dv are emulated with the classic functions (below).
| NOTE: in this VM sysN has to follow the variable directly ( sys-glX sysN ): it can not be inside a conditional block.
:glapi.try | "lib" --
	sys-glapi 1? ( 2drop ; ) drop
	loadlib 1? ( "_glapi_get_proc_address" getproc 'sys-glapi ! ; ) drop ;

#glapiok 0
:glapi.ini | --
	glapiok 1? ( drop ; ) drop 1 'glapiok !
	"libGL.so" glapi.try
	"libglapi.so" glapi.try
	"libglapi.so.0" glapi.try
	"/boot/system/add-ons/opengl/Software Pipe" glapi.try ;

::glproc | "name" -- address ; 0 if it does not exist
	dup SDL_GL_GetProcAddress 1? ( swap drop ; ) drop
	glapi.ini
	sys-glapi 0? ( 2drop 0 ; ) drop
	sys-glapi sys1 ;				| sysN has to follow the variable directly

::glapiaddr | -- addr ; address of _glapi_get_proc_address (0 = not found, see glproc)
	glapi.ini sys-glapi ;

::glGetIntegerv sys-glGetIntegerv sys2 drop ;		| pname 'data --
::glTexStorage2D sys-glTexStorage2D sys5 drop ;		| target levels ifmt w h --

| --- emulation of the DSA functions (OpenGL 4.5) that r3dv uses, with classic functions ---
| It restores the binding that it changes. Textures: only GL_TEXTURE_2D (the only target r3dv creates).
#dsa.b #dsa.c #dsa.d #dsa.e
#prevtex 0
#prevfb 0
#prevbuf 0

::glCreateFramebuffers | n 'ids --
	sys-glCreateFramebuffers 0? ( drop glGenFramebuffers ; ) drop
	sys-glCreateFramebuffers sys2 drop ;
::glCreateTextures | target n 'ids --
	sys-glCreateTextures 0? ( drop rot drop glGenTextures ; ) drop
	sys-glCreateTextures sys3 drop ;
::glTextureStorage2D | texture levels ifmt w h --
	sys-glTextureStorage2D 0? ( drop
		'dsa.e ! 'dsa.d ! 'dsa.c ! 'dsa.b !
		$8069 'prevtex glGetIntegerv
		$0DE1 swap glBindTexture
		$0DE1 dsa.b dsa.c dsa.d dsa.e glTexStorage2D
		$0DE1 prevtex glBindTexture ; ) drop
	sys-glTextureStorage2D sys5 drop ;
::glTextureParameteri | texture pname param --
	sys-glTextureParameteri 0? ( drop
		'dsa.c ! 'dsa.b !
		$8069 'prevtex glGetIntegerv
		$0DE1 swap glBindTexture
		$0DE1 dsa.b dsa.c glTexParameteri
		$0DE1 prevtex glBindTexture ; ) drop
	sys-glTextureParameteri sys3 drop ;
::glNamedFramebufferTexture | framebuffer attachment texture level --
	sys-glNamedFramebufferTexture 0? ( drop
		'dsa.d ! 'dsa.c ! 'dsa.b !
		$8CA6 'prevfb glGetIntegerv
		$8D40 swap glBindFramebuffer
		$8D40 dsa.b $0DE1 dsa.c dsa.d glFramebufferTexture2D
		$8D40 prevfb glBindFramebuffer ; ) drop
	sys-glNamedFramebufferTexture sys4 drop ;
::glCheckNamedFramebufferStatus sys-glCheckNamedFramebufferStatus sys2 ;
::glNamedFramebufferDrawBuffers sys-glNamedFramebufferDrawBuffers sys3 drop ;
::glCreateVertexArrays sys-glCreateVertexArrays sys2 drop ;
::glCreateBuffers sys-glCreateBuffers sys2 drop ;
::glNamedBufferStorage sys-glNamedBufferStorage sys5 drop ;
::glNamedBufferSubData | buffer offset size data --
	sys-glNamedBufferSubData 0? ( drop
		'dsa.d ! 'dsa.c ! 'dsa.b !
		$8F37 'prevbuf glGetIntegerv
		$8F37 swap glBindBuffer
		$8F37 dsa.b dsa.c dsa.d glBufferSubData
		$8F37 prevbuf glBindBuffer ; ) drop
	sys-glNamedBufferSubData sys4 drop ;
::glVertexArrayVertexBuffer sys-glVertexArrayVertexBuffer sys5 drop ;
::glVertexArrayElementBuffer sys-glVertexArrayElementBuffer sys2 drop ;
::glEnableVertexArrayAttrib sys-glEnableVertexArrayAttrib sys2 drop ;
::glVertexArrayAttribFormat sys-glVertexArrayAttribFormat sys6 drop ;
::glVertexArrayAttribBinding sys-glVertexArrayAttribBinding sys3 drop ;
::glBindTextures sys-glBindTextures sys3 drop ;

::glProgramUniform1i sys-glProgramUniform1i sys3 drop ;
::glBindBufferRange sys-glBindBufferRange sys5 drop ;
::glVertexAttribFormat sys-glVertexAttribFormat sys5 drop ;
::glVertexAttribBinding sys-glVertexAttribBinding sys2 drop ;
::glVertexBindingDivisor sys-glVertexBindingDivisor sys2 drop ;
::glColorMask sys-glColorMask sys4 drop ;
::glDepthMask sys-glDepthMask sys1 drop ;
::glCullFace sys-glCullFace sys1 drop ;
::glFrontFace sys-glFrontFace sys1 drop ;
::glBlitFramebuffer sys-glBlitFramebuffer sys10 drop ;
::glDrawBuffers sys-glDrawBuffers sys2 drop ;
::glCheckFramebufferStatus sys-glCheckFramebufferStatus sys1 ;
::glDeleteRenderbuffers sys-glDeleteRenderbuffers sys2 drop ;

::glClearDepth sys-glClearDepth sys1 drop ;
::glDebugMessageCallback sys-glDebugMessageCallback sys2 drop ;
::glDebugMessageControl sys-glDebugMessageControl sys6 drop ;
::glGetBufferSubData sys-glGetBufferSubData sys4 drop ;
::glUniform1f sys-glUniform1f sys2 drop ;
::glUniform2f sys-glUniform2f sys3 drop ;
::glUniform3f sys-glUniform3f sys4 drop ;
::glUniform4f sys-glUniform4f sys5 drop ;
::glTexImage1D sys-glTexImage1D sys8 drop ;
::glObjectLabel sys-glObjectLabel sys4 drop ;
::glDeleteFramebuffers sys-glDeleteFramebuffers sys2 drop ;
::glGenerateMipmap sys-glGenerateMipmap sys1 drop ;
::glClipControl | origin depth --
	sys-glClipControl 0? ( drop 2drop ; ) drop		| not available: the depth is [-1,1] and not [0,1] ( the shaders of r3dv expect [0,1] )
	sys-glClipControl sys2 drop ;
| --- API Initialization ---

::InitGLAPI
    0 SDL_GL_LoadLibrary
	"glGetIntegerv" glproc 'sys-glGetIntegerv !
	"glTexStorage2D" glproc 'sys-glTexStorage2D !
	"glClearBufferfv" glproc 'sys-glClearBufferfv !
    "glGetError" glproc 'sys-glGetError !
    "glGetString" glproc 'sys-glGetString !
    "glCreateProgram" glproc 'sys-glCreateProgram !
    "glDeleteProgram" glproc 'sys-glDeleteProgram !
    "glUseProgram" glproc 'sys-glUseProgram !
    "glValidateProgram" glproc 'sys-glValidateProgram !
    "glAttachShader" glproc 'sys-glAttachShader !
    "glDetachShader" glproc 'sys-glDetachShader !
    "glLinkProgram" glproc 'sys-glLinkProgram !
    "glGetProgramiv" glproc 'sys-glGetProgramiv !
    "glGetShaderInfoLog" glproc 'sys-glGetShaderInfoLog !
    "glGetProgramInfoLog" glproc 'sys-glGetProgramInfoLog !
    "glGetAttribLocation" glproc 'sys-glGetAttribLocation !
    "glEnableVertexAttribArray" glproc 'sys-glEnableVertexAttribArray !
    "glUniform1i" glproc 'sys-glUniform1i !
	"glUniform1ui" glproc 'sys-glUniform1ui !
    "glGetUniformLocation" glproc 'sys-glGetUniformLocation !
    "glUniform1iv" glproc 'sys-glUniform1iv !
    "glUniform2iv" glproc 'sys-glUniform2iv !
    "glUniform3iv" glproc 'sys-glUniform3iv !
    "glUniform4iv" glproc 'sys-glUniform4iv !
    "glUniform1fv" glproc 'sys-glUniform1fv !
    "glUniform2fv" glproc 'sys-glUniform2fv !
    "glUniform3fv" glproc 'sys-glUniform3fv !
    "glUniform4fv" glproc 'sys-glUniform4fv !
    "glUniformMatrix4fv" glproc 'sys-glUniformMatrix4fv !
    "glUniformMatrix3fv" glproc 'sys-glUniformMatrix3fv !
    "glVertexAttrib1fv" glproc 'sys-glVertexAttrib1fv !
    "glVertexAttrib2fv" glproc 'sys-glVertexAttrib2fv !
    "glVertexAttrib3fv" glproc 'sys-glVertexAttrib3fv !
    "glVertexAttrib4fv" glproc 'sys-glVertexAttrib4fv !
    "glVertexAttribDivisor" glproc 'sys-glVertexAttribDivisor !
    "glBindAttribLocation" glproc 'sys-glBindAttribLocation !
    "glClearColor" glproc 'sys-glClearColor !
    "glDisableVertexAttribArray" glproc 'sys-glDisableVertexAttribArray !
    "glIsProgram" glproc 'sys-glIsProgram !
    "glIsShader" glproc 'sys-glIsShader !
    "glBindFragDataLocation" glproc 'sys-glBindFragDataLocation !
    "glActiveTexture" glproc 'sys-glActiveTexture !
    "glDeleteTexturesEXT" glproc 'sys-glDeleteTextures !
    "glVertexPointer" glproc 'sys-glVertexPointer !
    "glClear" glproc 'sys-glClear !
    "glDrawElements" glproc 'sys-glDrawElements !
    "glDrawElementsInstanced" glproc 'sys-glDrawElementsInstanced !
    "glDrawArrays" glproc 'sys-glDrawArrays !
    "glDrawArraysInstanced" glproc 'sys-glDrawArraysInstanced !
    "glGenTextures" glproc 'sys-glGenTextures !
    "glBindTexture" glproc 'sys-glBindTexture !
    "glTexImage2D" glproc 'sys-glTexImage2D !
    "glTexParameteri" glproc 'sys-glTexParameteri !
    "glTexSubImage2D" glproc 'sys-glTexSubImage2D !
    "glEnable" glproc 'sys-glEnable !
    "glDisable" glproc 'sys-glDisable !
    "glBlendFunc" glproc 'sys-glBlendFunc !
    "glViewport" glproc 'sys-glViewport !
    "glScissor" glproc 'sys-glScissor !
    "glDepthFunc" glproc 'sys-glDepthFunc !
    "glCreateShader" glproc 'sys-glCreateShader !
    "glDeleteShader" glproc 'sys-glDeleteShader !
    "glShaderSource" glproc 'sys-glShaderSource !
    "glCompileShader" glproc 'sys-glCompileShader !
    "glGetShaderiv" glproc 'sys-glGetShaderiv !
    "glGenBuffers" glproc 'sys-glGenBuffers !
    "glBindBuffer" glproc 'sys-glBindBuffer !
    "glBindRenderbuffer" glproc 'sys-glBindRenderbuffer !
    "glBufferData" glproc 'sys-glBufferData !
    "glGetTexImage" glproc 'sys-glGetTexImage !
    "glBufferSubData" glproc 'sys-glBufferSubData !
    "glVertexAttribPointer" glproc 'sys-glVertexAttribPointer !
    "glVertexAttribIPointer" glproc 'sys-glVertexAttribIPointer !
    "glMapBuffer" glproc 'sys-glMapBuffer !
    "glUnmapBuffer" glproc 'sys-glUnmapBuffer !
    "glGetUniformBlockIndex" glproc 'sys-glGetUniformBlockIndex !
    "glUniformBlockBinding" glproc 'sys-glUniformBlockBinding !
    "glBindBufferBase" glproc 'sys-glBindBufferBase !
    "glGenVertexArrays" glproc 'sys-glGenVertexArrays !
    "glBindVertexArray" glproc 'sys-glBindVertexArray !
    "glDeleteBuffers" glproc 'sys-glDeleteBuffers !
    "glDeleteVertexArrays" glproc 'sys-glDeleteVertexArrays !
    "glBegin" glproc 'sys-glBegin !
    "glEnd" glproc 'sys-glEnd !
    "glColor4ubv" glproc 'sys-glColor4ubv !
    "glVertex3fv" glproc 'sys-glVertex3fv !
    "glTexCoord2fv" glproc 'sys-glTexCoord2fv !
    "glVertex2fv" glproc 'sys-glVertex2fv !
    "glGenFramebuffers" glproc 'sys-glGenFramebuffers !
    "glTexParameterfv" glproc 'sys-glTexParameterfv !
    "glBindFramebuffer" glproc 'sys-glBindFramebuffer !
    "glFramebufferTexture2D" glproc 'sys-glFramebufferTexture2D !
    "glDrawBuffer" glproc 'sys-glDrawBuffer !
    "glReadBuffer" glproc 'sys-glReadBuffer !
    "glPixelStorei" glproc 'sys-glPixelStorei !
    "glRenderbufferStorage" glproc 'sys-glRenderbufferStorage !
    "glFramebufferRenderbuffer" glproc 'sys-glFramebufferRenderbuffer !
    "glGenRenderbuffers" glproc 'sys-glGenRenderbuffers !
    "glGenQueries" glproc 'sys-glGenQueries !
    "glDeleteQueries" glproc 'sys-glDeleteQueries !
    "glBeginQuery" glproc 'sys-glBeginQuery !
    "glEndQuery" glproc 'sys-glEndQuery !
    "glGetQueryObjectuiv" glproc 'sys-glGetQueryObjectuiv !
    "glFenceSync" glproc 'sys-glFenceSync !
    "glClientWaitSync" glproc 'sys-glClientWaitSync !
    "glDeleteSync" glproc 'sys-glDeleteSync !
    "glBufferStorage" glproc 'sys-glBufferStorage !
    "glMapBufferRange" glproc 'sys-glMapBufferRange !
    "glClearNamedFramebufferfv" glproc 'sys-glClearNamedFramebufferfv !
    "glCreateFramebuffers" glproc 'sys-glCreateFramebuffers !
    "glCreateTextures" glproc 'sys-glCreateTextures !
    "glTextureStorage2D" glproc 'sys-glTextureStorage2D !
    "glTextureParameteri" glproc 'sys-glTextureParameteri !
    "glNamedFramebufferTexture" glproc 'sys-glNamedFramebufferTexture !
    "glCheckNamedFramebufferStatus" glproc 'sys-glCheckNamedFramebufferStatus !
    "glNamedFramebufferDrawBuffers" glproc 'sys-glNamedFramebufferDrawBuffers !
    "glCreateVertexArrays" glproc 'sys-glCreateVertexArrays !
    "glCreateBuffers" glproc 'sys-glCreateBuffers !
    "glNamedBufferStorage" glproc 'sys-glNamedBufferStorage !
    "glNamedBufferSubData" glproc 'sys-glNamedBufferSubData !
    "glVertexArrayVertexBuffer" glproc 'sys-glVertexArrayVertexBuffer !
    "glVertexArrayElementBuffer" glproc 'sys-glVertexArrayElementBuffer !
    "glEnableVertexArrayAttrib" glproc 'sys-glEnableVertexArrayAttrib !
    "glVertexArrayAttribFormat" glproc 'sys-glVertexArrayAttribFormat !
    "glVertexArrayAttribBinding" glproc 'sys-glVertexArrayAttribBinding !
    "glBindTextures" glproc 'sys-glBindTextures !
	
    "glProgramUniform1i" glproc 'sys-glProgramUniform1i !
    "glBindBufferRange" glproc 'sys-glBindBufferRange !
    "glVertexAttribFormat" glproc 'sys-glVertexAttribFormat !
    "glVertexAttribBinding" glproc 'sys-glVertexAttribBinding !
    "glVertexBindingDivisor" glproc 'sys-glVertexBindingDivisor !
    "glColorMask" glproc 'sys-glColorMask !
    "glDepthMask" glproc 'sys-glDepthMask !
    "glCullFace" glproc 'sys-glCullFace !
    "glFrontFace" glproc 'sys-glFrontFace !
    "glBlitFramebuffer" glproc 'sys-glBlitFramebuffer !
    "glDrawBuffers" glproc 'sys-glDrawBuffers !
    "glCheckFramebufferStatus" glproc 'sys-glCheckFramebufferStatus !
    "glDeleteRenderbuffers" glproc 'sys-glDeleteRenderbuffers !
	
	"glClearDepth" glproc 'sys-glClearDepth !
    "glDebugMessageCallback" glproc 'sys-glDebugMessageCallback !
    "glDebugMessageControl" glproc 'sys-glDebugMessageControl !
    "glGetBufferSubData" glproc 'sys-glGetBufferSubData !
    "glUniform1f" glproc 'sys-glUniform1f !
    "glUniform2f" glproc 'sys-glUniform2f !
    "glUniform3f" glproc 'sys-glUniform3f !
    "glUniform4f" glproc 'sys-glUniform4f !
    "glTexImage1D" glproc 'sys-glTexImage1D !
    "glObjectLabel" glproc 'sys-glObjectLabel !
    "glDeleteFramebuffers" glproc 'sys-glDeleteFramebuffers !
	"glGenerateMipmap" glproc 'sys-glGenerateMipmap !
	"glClipControl" glproc 'sys-glClipControl !
    ;

| --- SDL2 Context and Initialization ---

::SDLinitGL | "title" w h --
    5 1 SDL_GL_SetAttribute
    13 1 SDL_GL_SetAttribute
    14 8 SDL_GL_SetAttribute
    17 4 SDL_GL_SetAttribute
    18 6 SDL_GL_SetAttribute
    20 2 SDL_GL_SetAttribute
    21 2 SDL_GL_SetAttribute
    'sh ! 'sw !
    $3231 SDL_init
    $1FFF0000 dup sw sh $6 SDL_CreateWindow 'SDL_windows !
    SDL_windows SDL_GL_CreateContext 'SDL_context !
    1 SDL_GL_SetSwapInterval
    InitGLAPI
    ;

::SDLinitSGL | "title" w h --
    5 1 SDL_GL_SetAttribute
    13 1 SDL_GL_SetAttribute
    14 8 SDL_GL_SetAttribute
    17 4 SDL_GL_SetAttribute
    18 6 SDL_GL_SetAttribute
    20 2 SDL_GL_SetAttribute
    21 2 SDL_GL_SetAttribute
    'sh ! 'sw !
    $3231 SDL_init
    $1FFF0000 dup sw sh $6 SDL_CreateWindow dup 'SDL_windows !
    dup SDL_GL_CreateContext 'SDL_context !
    1 SDL_GL_SetSwapInterval
    dup -1 0 SDL_CreateRenderer 'SDLrenderer !
    SDL_RaiseWindow
    InitGLAPI
    ;

::SDLGLcls
    $4100 glClear
    ;

::SDLGLupdate
    SDL_windows SDL_GL_SwapWindow ;

::glInfo
    $1f00 glGetString .println
    $1f01 glGetString .println
    $1f02 glGetString .println
    $8B8C glGetString .println
    ;
	
:SDL_GL_CONTEXT_MAJOR_VERSION	17 ;
:SDL_GL_CONTEXT_MINOR_VERSION	18 ;
:SDL_GL_CONTEXT_PROFILE_MASK	21 ;
:SDL_GL_CONTEXT_PROFILE_CORE	1 ;
:SDL_GL_DOUBLEBUFFER	5 ;
:SDL_GL_DEPTH_SIZE	6 ;
	
##vcolorgl [ 0 0 0 1.0 ]
##vbasegl [ 1.0 ]

::GLpaper | $ffffff --
	'vcolorgl >a
	dup 8 >> $ff00 and da!+
	dup $ff00 and da!+
	$ff and 8 << da!+
	1.0 da! 
	4 'vcolorgl memfloat ;
	
::GlDepth | deeph --
	'vbasegl d! 1 'vbasegl memfloat ;
	
::GLcls
	$1800 0 'vcolorgl glClearBufferfv | GL_COLOR
	$1801 0 'vbasegl glClearBufferfv | GL_DEPTH
	;
	
::GLIni | w h --
	'sh ! 'sw !
    $3231 SDL_init
    SDL_GL_CONTEXT_MAJOR_VERSION 4 SDL_GL_SetAttribute
    SDL_GL_CONTEXT_MINOR_VERSION 4 SDL_GL_SetAttribute
    SDL_GL_CONTEXT_PROFILE_MASK SDL_GL_CONTEXT_PROFILE_CORE SDL_GL_SetAttribute
    SDL_GL_DOUBLEBUFFER 1 SDL_GL_SetAttribute
    SDL_GL_DEPTH_SIZE 24 SDL_GL_SetAttribute
    $1FFF0000 dup sw sh $22 SDL_CreateWindow 'SDL_windows !
    SDL_windows SDL_GL_CreateContext 'SDL_context !
    1 SDL_GL_SetSwapInterval
    InitGLAPI
	5 'vcolorgl memfloat
	;

::GLIniFull |--
    $3231 SDL_init
	0 SDLdfullsw 'sh ! 'sw !
    SDL_GL_CONTEXT_MAJOR_VERSION 4 SDL_GL_SetAttribute
    SDL_GL_CONTEXT_MINOR_VERSION 4 SDL_GL_SetAttribute
    SDL_GL_CONTEXT_PROFILE_MASK SDL_GL_CONTEXT_PROFILE_CORE SDL_GL_SetAttribute
    SDL_GL_DOUBLEBUFFER 1 SDL_GL_SetAttribute
    SDL_GL_DEPTH_SIZE 24 SDL_GL_SetAttribute
    $1FFF0000 dup sw sh $22 SDL_CreateWindow 'SDL_windows !
    SDL_windows SDL_GL_CreateContext 'SDL_context !
    1 SDL_GL_SetSwapInterval
    InitGLAPI
	5 'vcolorgl memfloat
	;
	
::GLend
    SDL_context SDL_Gl_DeleteContext
    SDL_windows SDL_DestroyWindow
    SDL_Quit ;
	
::GLUpdate
   SDL_windows SDL_GL_SwapWindow ;


