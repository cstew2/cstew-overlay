# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3 meson

DESCRIPTION=""
HOMEPAGE="http://gtkwave.sourceforge.net/"
EGIT_REPO_URI="https://github.com/gtkwave/libfst.git"

LICENSE="MIT"
SLOT="0"
KEYWORDS=""
IUSE=""

RDEPEND="
	app-arch/bzip2
	virtual/zlib
	dev-libs/glib:2
"
DEPEND="
	${RDEPEND}
"
BDEPEND="
	virtual/pkgconfig
"
