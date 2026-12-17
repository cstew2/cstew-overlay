# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=(python3_{13,14})
EGIT_SUBMODULES=( )
inherit git-r3 python-any-r1 cmake

DESCRIPTION="SystemVerilog compiler and language services"
HOMEPAGE="https://github.com/MikePopoloski/slang/"
EGIT_REPO_URI="https://github.com/MikePopoloski/slang.git"

LICENSE="MIT"
SLOT="0"
KEYWORDS=""
IUSE="mimalloc python threads"

DEPEND="dev-libs/boost[python,zlib]
		dev-libs/libfmt
		dev-cpp/tomlplusplus
		mimalloc? ( dev-libs/mimalloc )
		"
RDEPEND="${DEPEND}"
BDEPEND=""

src_configure() {
	local mycmakeargs=(
		"-DSLANG_INCLUDE_TOOLS=ON"
		"-DSLANG_INCLUDE_INSTALL=ON"
		"-DSLANG_INCLUDE_TESTS=OFF"
		"-DSLANG_INCLUDE_PYLIB=$(usex python ON OFF)"
		"-DSLANG_USE_THREADS=$(usex threads ON OFF)"
		"-DSLANG_USE_MIMALLOC=$(usex mimalloc ON OFF)"
		"-DSLANG_USE_SYSTEM_FMT=ON"
		"-DSLANG_USE_SYSTEM_BOOST=ON"
		"-DSLANG_USE_SYSTEM_TOMLPLUSPLUS=ON"
	)
	cmake_src_configure
}
