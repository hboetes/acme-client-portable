(use-modules (gnu packages autotools)
	     (gnu packages bison)
	     (gnu packages commencement)
	     (gnu packages gawk)
	     (gnu packages m4)
	     (gnu packages tls)
	     (guix packages))

(packages->manifest (list automake
			  autoconf
			  bison
			  coreutils
			  gcc-toolchain
			  gnu-make
			  grep
			  m4
			  mawk
			  openssl
			  sed))
