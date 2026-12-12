# main Makefile.am for BBDB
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

ACLOCAL_AMFLAGS = -I m4

SUBDIRS = lisp tex

if DOCS
SUBDIRS += doc
endif

# ChangeLog, COPYING, INSTALL, NEWS, README and AUTHORS are distributed
# by Automake all by themselves.
dist_doc_DATA = AUTHORS COPYING ChangeLog NEWS README TODO

EXTRA_DIST = autogen.sh

BBDB_ELPA_DIR = bbdb-$(PACKAGE_VERSION)
BBDB_ELPA_PACKAGE = $(BBDB_ELPA_DIR).tar

# doc/dir is needed for the ELPA package
doc/dir: doc/bbdb.info
	$(AM_V_GEN)$(INSTALL_INFO) --dir-file=$@ $<

CLEANFILES = doc/dir $(BBDB_ELPA_PACKAGE)

# Package everything in a form suitable for ELPA.  An ELPA tarball is a
# flat directory, so we stage the files rather than tar them in place;
# that also keeps this working for VPATH builds, where the sources and
# the generated files live in different trees.
.PHONY: elpa
elpa: all doc/dir
	$(AM_V_at)rm -rf $(BBDB_ELPA_DIR)
	$(AM_V_at)$(MKDIR_P) $(BBDB_ELPA_DIR)
	$(AM_V_at)cp -p $(srcdir)/README $(srcdir)/COPYING $(BBDB_ELPA_DIR)
	$(AM_V_at)cp -p $(srcdir)/lisp/*.el $(BBDB_ELPA_DIR)
	$(AM_V_at)cp -p lisp/bbdb-site.el lisp/bbdb-pkg.el $(BBDB_ELPA_DIR)
	$(AM_V_at)cp -p $(srcdir)/tex/*.sty $(BBDB_ELPA_DIR)
	$(AM_V_at)cp -p doc/bbdb.info doc/dir $(BBDB_ELPA_DIR)
#	package.el generates bbdb-autoloads.el on installation, which
#	takes the place of bbdb-loaddefs.el, and bbdb-genloaddefs.el is
#	only of interest to the build.
	$(AM_V_at)rm -f $(BBDB_ELPA_DIR)/bbdb-loaddefs.el \
			$(BBDB_ELPA_DIR)/bbdb-genloaddefs.el
	$(AM_V_GEN)$(AMTAR) -cf $(BBDB_ELPA_PACKAGE) $(BBDB_ELPA_DIR)
	$(AM_V_at)rm -rf $(BBDB_ELPA_DIR)
	@echo "Created $(BBDB_ELPA_PACKAGE)"
