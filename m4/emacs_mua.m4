### emacs_mua.m4 --- --with-FOO-dir options for the non-bundled MUAs

## Copyright (C) 2013-2017 Roland Winkler <winkler@gnu.org>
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

# EMACS_MUA(TAG, OPTION, PRETTY-NAME, PROBE-LIBRARY)
# --------------------------------------------------
# Add a --with-OPTION-dir=DIR option naming the Lisp directory of the
# mail user agent PRETTY-NAME.  DIR is validated by looking for
# PROBE-LIBRARY in it, canonicalized into the shell variable TAGDIR, and
# prepended to AM_ELCFLAGS so that the MUA is on the load path when BBDB
# is byte-compiled.  The Automake conditional TAG is true iff the option
# was given.
#
# These MUAs are not part of GNU Emacs, so BBDB can only be built with
# support for them if the user says where they live.
AC_DEFUN([EMACS_MUA],
[AC_ARG_WITH([$2-dir],
  [AS_HELP_STRING([--with-$2-dir=DIR],
     [where to find the $3 lisp directory])],,
  [with_$2_dir=no])
AS_IF([test "x$with_$2_dir" != xno && test "x$with_$2_dir" != x],
  [AC_MSG_CHECKING([for $3 lisp files])
   # Convert the path to an absolute one and canonicalize it.
   $1DIR=`${EMACS} --batch --quick \
     --eval "(message \"%s\" (expand-file-name \"${with_$2_dir}\"))" 2>&1`
   _bbdb_locate=`${EMACS} --batch --quick --directory="${$1DIR}" \
     --eval "(if (locate-library \"$4\") (message \"yes\"))" 2>&1`
   AS_IF([test "x$_bbdb_locate" = x],
     [AC_MSG_RESULT([no])
      AC_MSG_ERROR([$4.el must exist in the directory passed to --with-$2-dir])])
   AC_MSG_RESULT([$$1DIR])
   # Prepend $1DIR to AM_ELCFLAGS.
   AM_ELCFLAGS="--directory=$$1DIR $AM_ELCFLAGS"])
AM_CONDITIONAL([$1], [test "x$$1DIR" != x])dnl
])

AC_DEFUN([EMACS_VM],      [EMACS_MUA([VM],      [vm],      [VM],          [vm-autoloads])])
AC_DEFUN([EMACS_MU4E],    [EMACS_MUA([MU4E],    [mu4e],    [Mu4e],        [mu4e-vars])])
AC_DEFUN([EMACS_WL],      [EMACS_MUA([WL],      [wl],      [Wanderlust],  [wl-vars])])
AC_DEFUN([EMACS_NOTMUCH], [EMACS_MUA([NOTMUCH], [notmuch], [Notmuch],     [notmuch])])
