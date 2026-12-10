### emacs_version.m4 --- check that Emacs is new enough for BBDB

## Copyright (C) 2010-2022 Free Software Foundation, Inc.
##
## This file is part of the Insidious Big Brother Database (aka BBDB),
##
## BBDB is free software: you can redistribute it and/or modify
## it under the terms of the GNU General Public License as published by
## the Free Software Foundation, either version 3 of the License, or
## (at your option) any later version.
##
## BBDB is distributed in the hope that it will be useful,
## but WITHOUT ANY WARRANTY; without even the implied warranty of
## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
## GNU General Public License for more details.
##
## You should have received a copy of the GNU General Public License
## along with BBDB.  If not, see <https://www.gnu.org/licenses/>.

# EMACS_VERSION_CHECK(MINIMUM-VERSION)
# ------------------------------------
# Set the shell variable emacs_version and fail unless $EMACS is at
# least MINIMUM-VERSION.  Emacs itself does the comparison, so that we
# need not reimplement version-list ordering in the shell.
AC_DEFUN([EMACS_VERSION_CHECK],
[AC_MSG_CHECKING([whether $EMACS is at least version $1])
emacs_version=`${EMACS} --batch --quick \
  --eval '(message "%s" emacs-version)' 2>&1`
_bbdb_ok=`${EMACS} --batch --quick \
  --eval '(message "%s" (if (version< emacs-version "$1") "no" "yes"))' 2>&1`
AC_MSG_RESULT([$emacs_version])
AS_IF([test "x$_bbdb_ok" != xyes],
  [AC_MSG_ERROR([BBDB requires GNU Emacs $1 or newer, but $EMACS is $emacs_version])])dnl
])
