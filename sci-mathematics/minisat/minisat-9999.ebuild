# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake git-r3

DESCRIPTION="Small yet efficient SAT solver with reference paper"
HOMEPAGE="http://minisat.se/Main.html
	https://github.com/stp/minisat/"
EGIT_REPO_URI="https://github.com/stp/minisat.git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE="doc"

RDEPEND="virtual/zlib:="
DEPEND="${RDEPEND}"

PATCHES=( "${FILESDIR}/fix-cmake.patch" )

src_configure() {
	local -a mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
		-DSTATICCOMPILE=OFF
		-DMINISAT_BUILD_TESTS=OFF
		-DCMAKE_INSTALL_LIBDIR="$(get_libdir)"
		-DCMAKE_SKIP_RPATH=ON
		-DCMAKE_SKIP_INSTALL_RPATH=ON
	)

	cmake_src_configure
}
