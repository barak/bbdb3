# configure.ac --- configuration setup for BBDB

# Copyright (C) 2000-2001 Didier Verna <didier@xemacs.org>
# Copyright (C) 2011-2023 Roland Winkler <winkler@gnu.org>
#
# Author:        Didier Verna <didier@xemacs.org>
# Maintainer:    Roland Winkler <winkler@gnu.org>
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
#
# Process this file with autoconf to produce a configure script.

AC_PREREQ([2.69])

AC_INIT([bbdb],[3.2.2d],[bbdb-user@nongnu.org],[],
        [https://savannah.nongnu.org/projects/bbdb/])
AC_CONFIG_SRCDIR([lisp/bbdb.el])
AC_CONFIG_MACRO_DIRS([m4])
AC_CONFIG_AUX_DIR([build-aux])

# AM_ELCFLAGS and the "info-in-builddir" option require GNU Automake 1.13
# or newer.
AM_INIT_AUTOMAKE([1.13 -Wall gnu info-in-builddir])

# Process options
AC_MSG_CHECKING([whether to build the Info manual])
AC_ARG_ENABLE([docs],
       [AS_HELP_STRING([--disable-docs],
          [do not build or install the Info manual (default: build it)])],,
       [enable_docs=yes])
AC_MSG_RESULT([$enable_docs])
AM_CONDITIONAL([DOCS], [test "x${enable_docs}" = xyes])

# Building the PDF manual needs a working TeX installation, which is a
# much heavier requirement than makeinfo.  So it is opt-in.
AC_MSG_CHECKING([whether to build the PDF manual])
AC_ARG_ENABLE([pdf],
       [AS_HELP_STRING([--enable-pdf],
          [also build and install the PDF manual (needs TeX)])],,
       [enable_pdf=no])
AS_IF([test "x${enable_docs}" != xyes], [enable_pdf=no])
AC_MSG_RESULT([$enable_pdf])
AM_CONDITIONAL([PDF], [test "x${enable_pdf}" = xyes])

# Checks for programs.
AC_PROG_INSTALL
AC_PROG_MKDIR_P
AC_PROG_SED
# Used by the "elpa" target to build the info "dir" file.
AC_PATH_PROG([INSTALL_INFO], [install-info], [install-info],
             [$PATH$PATH_SEPARATOR/usr/sbin$PATH_SEPARATOR/sbin])

# Search for Emacs.  AM_PATH_LISPDIR sets EMACS and lispdir.
AM_PATH_LISPDIR
AS_IF([test "x$EMACS" = xno], [AC_MSG_ERROR([cannot find Emacs])])
EMACS_VERSION_CHECK([25.1])

# Checks for the mail user agents that do not come with GNU Emacs.
EMACS_VM
EMACS_MU4E
EMACS_WL
EMACS_NOTMUCH
AC_SUBST([AM_ELCFLAGS])

# Generate lisp/bbdb-site.el via lisp/Makefile as pkgdatadir is only known
# at "make" time.
AC_CONFIG_FILES([Makefile
                 lisp/Makefile
                 lisp/bbdb-pkg.el
                 doc/Makefile
                 tex/Makefile])

AC_OUTPUT

AC_MSG_NOTICE([

  BBDB $PACKAGE_VERSION is configured:

    Emacs:             $EMACS ($emacs_version)
    Lisp directory:    $lispdir
    TeX style files:   \${datarootdir}/$PACKAGE
    Info manual:       $enable_docs
    PDF manual:        $enable_pdf
    VM support:        ${VMDIR:-no}
    Mu4e support:      ${MU4EDIR:-no}
    Wanderlust support:${WLDIR:-no}
    Notmuch support:   ${NOTMUCHDIR:-no}
])
