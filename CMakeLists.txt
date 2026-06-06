# elib - Portable Emacs Lisp utilities library.
cmake_minimum_required(VERSION 3.16)

if(NOT DEFINED XEMACS_PKG_INSTALL_PREFIX)
  project(xemacs-pkg-elib VERSION 1.15 LANGUAGES NONE)
  list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../../cmake")
  find_package(XEmacs REQUIRED)
  include(XEmacsPackage)
  set(XEMACS_PKG_INSTALL_PREFIX "share/xemacs/xemacs-packages")
  set(XEMACS_PKG_SOURCE_DIR_elib "${CMAKE_CURRENT_SOURCE_DIR}" CACHE INTERNAL "")
endif()

xemacs_add_package(
  NAME elib
  VERSION 1.15
  PKG_TYPE single-file
  CATEGORY standard
  REQUIRES xemacs-base
  MAINTAINER "XEmacs Development Team <xemacs-beta@xemacs.org>"
  AUTHOR_VERSION 1.0

  ELCS
    stack-f.elc stack-m.elc queue-f.elc queue-m.elc
    elib-node.elc dll.elc dll-debug.elc bintree.elc
    avltree.elc cookie.elc string.elc read.elc unique.elc

  EXTRA_SOURCES NEWS README

  STANDARD_DOCS

  TEST_FILES elib-test.el
)
