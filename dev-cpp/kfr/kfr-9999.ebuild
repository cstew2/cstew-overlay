# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inheirit git-r3

DESCRIPTION="Fast, modern C++ DSP framework"
HOMEPAGE="www.kfrlib.com"
EGIT_REPO_URI="https://github.com/kfrlib/kfr.git"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS=""
IUSE="boost capi clang"

DEPEND="boost?( dev-libs/boost )
		clang?( llvm-core/clang )"
RDEPEND="${DEPEND}"
BDEPEND=""

src_configure() {
	local mycmakeargs=(
		"-DKFR_USE_BOOT=$(usex boost YES NO)"
		"-DKFR_USE_BOOST_MATH=$(usex boost YES NO)"
		"-DKFR_ENABLE_CAPI_BUILD=$(usex capi YES NO)"
		"-DKFR_INSTALL_LICENSE=NO"
	)

	if use clang; then
		mycmakeargs=(
		"-DCMAKE_C_COMPILER=clang"
		"-DCMAKE_CXX_COMPILER=clang++"
		)
	fi

	cmake_src_configure
}
