(use-modules (gnu packages autotools)
	     (gnu packages bison)
	     (gnu packages commencement)
	     (gnu packages compression)
	     (gnu packages gawk)
	     (gnu packages m4)
	     (gnu packages tls)
	     (guix packages))

(packages->manifest (list automake
			  autoconf
			  bison
			  coreutils
			  findutils
			  gcc-toolchain
			  gnu-make
			  grep
			  gzip
			  m4
			  mawk
			  openssl
			  sed
			  tar))
