# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3 meson

DESCRIPTION="A wave viewer for LXT, LXT2, VZT, GHW and standard Verilog VCD/EVCD files"
HOMEPAGE="http://gtkwave.sourceforge.net/"
EGIT_REPO_URI="https://github.com/gtkwave/gtkwave.git"

LICENSE="GPL-2 MIT"
SLOT="0"
KEYWORDS=""
IUSE="fasttree judy lzma manymarkers struct_packing wayland X"

RDEPEND="
	app-arch/bzip2
	dev-libs/glib:2
	sci-electronics/libfst
	virtual/zlib:=
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/pango
	x11-libs/gtk+:3[wayland?,X?]
	gui-libs/gtk:4[wayland?,X?]
	judy? ( dev-libs/judy )
	lzma? ( app-arch/xz-utils )
"
DEPEND="
	${RDEPEND}
	net-libs/libtirpc
"
BDEPEND="
	dev-util/gperf
	virtual/pkgconfig
"

src_configure() {
	local emesonargs=(
		$(meson_feature judy)
		$(meson_use fasttree)
		$(meson_use manymarkers)
		$(meson_use struct_packing)
	)
	meson_src_configure
}
