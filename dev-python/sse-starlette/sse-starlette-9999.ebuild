# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=(python3_{13,14})
EGIT_SUBMODULES=()

inherit git-r3 distutils-r1

DESCRIPTION="SSE plugin for Starlette"
HOMEPAGE="https://github.com/sysid/sse-starlette"
EGIT_REPO_URI="https://github.com/sysid/${PN}.git"

LICENSE="BSD"
SLOT="0"
KEYWORDS=""

DEPEND="dev-python/anyio
		 dev-python/starlette
		 dev-python/uvicorn"
RDEPEND="${DEPEND}"
