# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3 cmake toolchain-funcs

DESCRIPTION="Fast, modern C++ DSP framework"
HOMEPAGE="www.kfrlib.com"
EGIT_REPO_URI="https://github.com/kfrlib/kfr.git"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS=""
IUSE="boost capi clang flac"

DEPEND="boost? ( dev-libs/boost )
		clang? ( llvm-core/clang )
		flac? ( media-libs/flac
				media-libs/libogg )"
RDEPEND="${DEPEND}"
BDEPEND=""

PATCHES=( "${FILESDIR}/install_paths.patch" )

src_configure() {
	if use clang; then
		export CC=clang
		export CXX=clang++
	fi

	local mycmakeargs=(
		"-DKFR_USE_BOOST=$(usex boost YES NO)"
		"-DKFR_USE_BOOST_MATH=$(usex boost YES NO)"
		"-DKFR_ENABLE_CAPI_BUILD=$(usex capi YES NO)"
		"-DKFR_ENABLE_FLAC=$(usex flac YES NO)"
		"-DKFR_ENABLE_MULTIARCH=OFF"
		"-DKFR_INSTALL_LICENSE=NO"
	)
	cmake_src_configure
}
