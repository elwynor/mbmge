###############################################################################
#####               This makefile generates MBMGE.DLL                     #####
###############################################################################
!include $(WGDEV)\src\gcrules.mak

PARSEOPTS = $(PARSEOPTS) -DIS30

DEFILE = 

VIRFILES =

DLLLIB =              \
     $(DLLLIB)        \
     wgserver.lib     \
     galme.lib        \
     galgsbl.lib

!if $(OS) == WG2
DLLLIB = $(DLLLIB) $(BORLAND)\lib\mathh.lib ${DOSEXT}\bc4\lib\phapi.lib
MATHDLL = $(DOSEXT)\bc4\lib\fpdmy
DEFILE = $(WGLIBDIR)\mathdef.def
!endif

OBJFILES =          \
     ${TEMPDIR}\gemain.obj     \
     ${TEMPDIR}\gefuncs.obj    \
     ${TEMPDIR}\gecmds.obj     \
     ${TEMPDIR}\gecybs.obj     \
     ${TEMPDIR}\geplanet.obj   \
     ${TEMPDIR}\gedroids.obj   \
     ${TEMPDIR}\gelib.obj   

start:              \
     $(GCBUILD)     \
     mbmge.dll

mbmge.dll:         \
     .\mbmge.h    \
     .\mbmgehlp.h    \
     .\mbmgeshp.h    \
     $(OBJFILES)    \
     $(DLLLIB)      \
     $(DEFILE)      \
     $(VIRFILES)
     $(LINK) $(LIBCMD) @&&|
$(PRODLL) ${MATHDLL} $(OBJFILES)
$(RUNDIR)\$&
$(RUNDIR)\$&
$(DLLLIB) $(LINKDLL)
$(DEFILE)
|

