# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=(python3_{13,14})
EGIT_SUBMODULES=( )
inherit git-r3 python-any-r1 cmake

DESCRIPTION="SystemVerilog design elaborator into word-level netlist form"
HOMEPAGE="https://github.com/povik/sv-elab"
EGIT_REPO_URI="https://github.com/povik/sv-elab.git"

LICENSE="MIT"
SLOT="0"
KEYWORDS=""
IUSE=""

DEPEND="dev-lang/slang
		dev-libs/libfmt
		"
RDEPEND="${DEPEND}"
BDEPEND=""

PATCHES=( "${FILESDIR}/unbundle.patch" )

src_configure() {
	local mycmakeargs=(
		"-DBUILD_AS_PLUGIN=ON"
		"-DWITH_COVERAGE=OFF"
		"-DWITH_UBSAN=OFF"
		"-DWITH_ASAN=OFF"
		"-DUSE_EXTERNAL_FMT=ON"
		"-DUSE_EXTERNAL_SLANG=ON"
	)
	cmake_src_configure
}
