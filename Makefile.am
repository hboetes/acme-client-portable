bin_PROGRAMS = acme-client

acme_client_SOURCES = \
	compat.c \
	compat.h \
	compat_bsd_sys_queue.h \
	compat_vis.c \
	compat_vis.h \
	usr.sbin/acme-client/acctproc.c \
	usr.sbin/acme-client/base64.c \
	usr.sbin/acme-client/certproc.c \
	usr.sbin/acme-client/chngproc.c \
	usr.sbin/acme-client/dbg.c \
	usr.sbin/acme-client/dnsproc.c \
	usr.sbin/acme-client/extern.h \
	usr.sbin/acme-client/fileproc.c \
	usr.sbin/acme-client/http.c \
	usr.sbin/acme-client/http.h \
	usr.sbin/acme-client/jsmn.c \
	usr.sbin/acme-client/jsmn.h \
	usr.sbin/acme-client/json.c \
	usr.sbin/acme-client/key.c \
	usr.sbin/acme-client/key.h \
	usr.sbin/acme-client/keyproc.c \
	usr.sbin/acme-client/main.c \
	usr.sbin/acme-client/netproc.c \
	usr.sbin/acme-client/parse.h \
	usr.sbin/acme-client/parse.y \
	usr.sbin/acme-client/revokeproc.c \
	usr.sbin/acme-client/util.c

acme_client_CPPFLAGS = -I$(srcdir)/usr.sbin/acme-client
acme_client_CFLAGS = @OPENSSL_INCLUDES@ @LIBTLS_INCLUDES@
acme_client_LDADD = @OPENSSL_LIBS@ @LIBTLS_LIBS@
acme_client_LDFLAGS = @OPENSSL_LDFLAGS@ @LIBTLS_LDFLAGS@

AM_TESTS_ENVIRONMENT = abs_srcdir=$(abs_srcdir) srcdir=$(srcdir)
TESTS = \
	tests/test-alternative-names \
	tests/test-basic-ecdsa \
	tests/test-basic-rsa

EXTRA_DIST = \
	INSTALL \
	README \
	tests/acme-client.conf.alternative-names \
	tests/acme-client.conf.basic-ecdsa \
	tests/acme-client.conf.basic-rsa \
	tests/nginx.conf \
	tests/pebble.json \
	tests/test-alternative-names \
	tests/test-basic-ecdsa \
	tests/test-basic-rsa \
	tests/test.inc

AM_DISTCHECK_CONFIGURE_FLAGS = --enable-test-build

dist_man_MANS = \
	usr.sbin/acme-client/acme-client.1 \
	usr.sbin/acme-client/acme-client.conf.5
