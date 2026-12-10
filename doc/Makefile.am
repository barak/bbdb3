# doc/Makefile.am for BBDB
#
# Copyright (C) 2013 Christian Egli <christian.egli@sbs.ch>
# Copyright (C) 2013-2017 Roland Winkler <winkler@gnu.org>
#
# This file is part of the Insidious Big Brother Database (aka BBDB),
#
# BBDB is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# BBDB is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with BBDB.  If not, see <https://www.gnu.org/licenses/>.

info_TEXINFOS = bbdb.texi
# Automake generates version.texi (and stamp-vti) itself, from the
# package version, because bbdb.texi says "@include version.texi".
bbdb_TEXINFOS = doclicense.texi gpl.texi version.texi

# makeinfo is strict about cross-references and node structure; keep it
# that way rather than papering over problems in the manual.
AM_MAKEINFOFLAGS = --no-split
AM_MAKEINFOHTMLFLAGS = --no-split

if PDF
doc_DATA = bbdb.pdf
all-local: bbdb.pdf
endif
