AC_PREREQ([2.69])

AC_INIT([acme-client],[1.3.0-rc1],[wolf@wolfsden.cz])

AC_CONFIG_SRCDIR([usr.sbin/acme-client/main.c],
	[usr.sbin/acme-client/acctproc.c],
	[usr.sbin/acme-client/fileproc.c])

AC_CONFIG_AUX_DIR([build-aux])
AC_CONFIG_HEADERS([config.h])
AC_CONFIG_MACRO_DIR([m4])

AC_CANONICAL_HOST

AM_INIT_AUTOMAKE([
	-Wall -Werror foreign color-tests parallel-tests subdir-objects
])

AC_PROG_CC
AC_PROG_CPP
AC_PROG_CPP_WERROR
AC_PROG_YACC

AX_CHECK_OPENSSL([], [AC_MSG_ERROR([Openssl not found.])])

AC_FUNC_FORK
AC_CHECK_HEADERS([bsd/sys/queue.h])
AC_CHECK_HEADERS([err.h])
AC_CHECK_FUNCS([pledge unveil])
AC_REPLACE_FUNCS([
	asprintf
	reallocarray
	recallocarray
	strlcat
	strtonum
	vasprintf
])

AX_ADD_CFLAG([-D_GNU_SOURCE=1])
AX_ADD_CFLAG([-Wall])
AX_ADD_CFLAG([-Wextra])
AX_ADD_CFLAG([-Wformat])
AX_ADD_CFLAG([-Wmissing-declarations])
AX_ADD_CFLAG([-Wmissing-prototypes])
AX_ADD_CFLAG([-Wpointer-arith])
AX_ADD_CFLAG([-Wshadow])
AX_ADD_CFLAG([-Wsign-compare])
AX_ADD_CFLAG([-Wstrict-prototypes])
AX_ADD_CFLAG([-Wno-pointer-sign])
dnl#AX_ADD_CFLAG([-Wundef])
AX_ADD_CFLAG([-Wunused])
AX_ADD_CFLAG([-Wvla])

dnl#AX_ADD_CFLAG([-Wcast-qual])
dnl#AX_ADD_CFLAG([-Wconversion])
dnl#AX_ADD_CFLAG([-fasynchronous-unwind-tables])
dnl#AX_ADD_CFLAG([-pedantic])
dnl#AX_ADD_CFLAG([-pipe])
AX_ADD_CFLAG([-std=c99])

# Handle -flto in platform specific manner
case "$host" in
*solaris*)
	# flto seems broken on solaris, so do not use it:
	# https://github.com/graywolf/acme-client-portable/pull/5#issuecomment-599510762
	;;
*)
	AX_ADD_CFLAG([-flto])
	AX_ADD_LDFLAG([-flto])
	;;
esac

# Platform specific CPPFLAGS
case "$host" in
*aix*|*os400*)
	# malloc is different, workaround
	CPPFLAGS="$CPPFLAGS -D_LINUX_SOURCE_COMPAT"
	;;
esac

AC_ARG_ENABLE(
	[devel],
	[  --enable-devel   Enable development compilation flags],
	[
		dnl AX_ADD_CFLAG([-g])
		dnl AX_ADD_CFLAG([-O0])
		dnl Since the test programs used by configure do not compile
		dnl without warnings, probing for support of these two flags is
		dnl problematic. Since this is just for devel mode, let's just
		dnl assume they are always supported.
		CFLAGS="$CFLAGS -Werror"
		CFLAGS="$CFLAGS -pedantic-errors"
	])

AC_ARG_ENABLE(
	[test-build],
	[  --enable-test-build Useful only for make check under libressl])
AS_IF([test "x$enable_test_build" = xyes],
	[AC_DEFINE([ENABLE_TEST_BUILD], [1], [Define if you want to do test build])])

AC_ARG_WITH([libtls], AS_HELP_STRING([--with-libtls], [Use libtls]))
AS_IF([test "x$with_libtls" = xyes],
	[PKG_CHECK_MODULES([LIBTLS], [libtls])
	 AC_DEFINE([WITH_LIBTLS], [1], [Define if you want to use libtls])])

AC_CONFIG_FILES([Makefile])

AC_OUTPUT
