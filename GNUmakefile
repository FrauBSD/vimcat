############################################################ IDENT(1)
#
# $Title: Makefile for installing viotop $
# $Copyright: 2020 Devin Teske. All rights reserved. $
# $FrauBSD: vimcat/GNUmakefile 2026-12-15 22:11:24 -0800 freebsdfrau $
#
############################################################ CONFIGURATION

DESTDIR=	
BINDIR=		$(DESTDIR)/usr/bin
MANDIR=		$(DESTDIR)/usr/share/man/man1

############################################################ PATHS

CP_F=		cp -f
LN_SF=		ln -sf
MKDIR_P=	mkdir -p
RM_F=		rm -f

############################################################ OBJECTS

PROG=		vimcat

############################################################ TARGETS

all:
	@printf "Options:\n"
	@printf "\tmake install\tInstall $(PROG)\n"
	@printf "\tmake uninstall\tUninstall $(PROG)\n"

install:
	$(MKDIR_P) $(BINDIR) $(MANDIR)
	$(CP_F) $(PROG) $(BINDIR)/
	$(CP_F) $(PROG)n $(BINDIR)/
	$(CP_F) $(PROG).1 $(MANDIR)/
	$(LN_SF) $(PROG).1 $(MANDIR)/$(PROG)n.1

uninstall:
	$(RM_F) $(BINDIR)/$(PROG) $(BINDIR)/$(PROG)n

################################################################################
# END
################################################################################
