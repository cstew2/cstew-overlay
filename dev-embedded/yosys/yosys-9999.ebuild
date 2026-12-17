# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=(python3_{13,14})
LLVM_COMPAT=({22,23})
EGIT_SUBMODULES=( symfpu )
inherit git-r3 cmake llvm-r2 python-any-r1

DESCRIPTION="Yosys Open SYnthesis Suite. This is a framework for RTL synthesis tools."
HOMEPAGE="https://www.clifford.at/yosys/"
EGIT_REPO_URI="https://github.com/YosysHQ/yosys.git"

LICENSE="ISC"
SLOT="0"
KEYWORDS=""
IUSE=""

DEPEND="app-alternatives/lex
		app-alternatives/yacc
		dev-cpp/json11
		dev-embedded/abc
		dev-embedded/sv-elab
		dev-lang/slang
		dev-lang/tcl
		dev-libs/cxxopts
		dev-libs/libffi
		media-gfx/graphviz
		media-gfx/xdot
		sys-apps/gawk
		sys-libs/readline
		virtual/zlib
		$(llvm_gen_dep 'llvm-core/clang:${LLVM_SLOT}=')"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig
		"

PATCHES=( "${FILESDIR}/unbundle.patch" )

pkg_setup() {
	llvm-r2_pkg_setup
	python_setup
}

src_configure() {
	local mycmakeargs=(
		"-DYOSYS_ABC_EXECUTABLE=${EPREFIX}/usr/bin/abc"
		"-DYOSYS_INSTALL_DRIVER=ON"
		"-DPython3_EXECUTABLE=${PYTHON}"
		"-DYOSYS_USE_BUNDLED_LIBS=OFF"
		"-DYOSYS_WITHOUT_SLANG=ON"
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	python_fix_shebang "${ED}"/usr/bin/yosys-smtbmc "${ED}"/usr/bin/yosys-witness
}
