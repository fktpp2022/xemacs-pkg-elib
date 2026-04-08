# Makefile for XEmacs development lisp code

# This file is part of XEmacs.

# XEmacs is free software; you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the
# Free Software Foundation; either version 2, or (at your option) any
# later version.

# XEmacs is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License
# for more details.

# You should have received a copy of the GNU General Public License
# along with XEmacs; see the file COPYING.  If not, write to
# the Free Software Foundation, Inc., 59 Temple Place - Suite 330,
# Boston, MA 02111-1307, USA.

# This XEmacs package contains independent single file lisp packages

VERSION = 1.15
AUTHOR_VERSION = 1.0
MAINTAINER = XEmacs Development Team <xemacs-beta@xemacs.org>
PACKAGE = elib
PKG_TYPE = single-file
REQUIRES = xemacs-base # sort.el is used in unique.el
CATEGORY = standard

EXTRA_SOURCES = NEWS README

STANDARD_DOCS = t
EXTRA_TEXI_FILES = gpl.texi

ELCS = stack-f.elc stack-m.elc queue-f.elc queue-m.elc \
       elib-node.elc dll.elc dll-debug.elc bintree.elc \
       avltree.elc cookie.elc string.elc read.elc unique.elc

include ../../XEmacs.rules

in-place: inplace-sourceinfo
