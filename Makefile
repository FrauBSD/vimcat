############################################################ LICENSE
#
# SPDX-License-Identifier: BSD-2-Clause
#
# Copyright (c) 2017-2026 Devin Teske <dteske@FreeBSD.org>
#
############################################################ IDENT(1)
#
# $Title: vimcat - print a file with Vim syntax highlighting $
# $Copyright: 2017-2026 Devin Teske. All rights reserved. $
# $FrauBSD: vimcat/Makefile 2026-12-16 10:08:38 -0800 freebsdfrau $
#
############################################################ PATHS

PREFIX?=	/usr/local
BINDIR?=	${PREFIX}/bin
MANDIR?=	${PREFIX}/share/man/man1

############################################################ FILES

BIN=		vimcat vimcath vimcatn
MAN1=		vimcat
MANLINKS=	vimcath vimcatn

############################################################ TARGETS

.PHONY: all

all:

.PHONY: install

install: all
	mkdir -p ${DESTDIR}${BINDIR} ${DESTDIR}${MANDIR}
	install -m 755 ${BIN} ${DESTDIR}${BINDIR}
.for m in ${MAN1}
	gzip -cn ${m}.1 > ${DESTDIR}${MANDIR}/${m}.1.gz
	chmod 444 ${DESTDIR}${MANDIR}/${m}.1.gz
.endfor
.for link in ${MANLINKS}
	ln -sf ${MAN1}.1.gz ${DESTDIR}${MANDIR}/${link}.1.gz
.endfor

################################################################################
# END
################################################################################
