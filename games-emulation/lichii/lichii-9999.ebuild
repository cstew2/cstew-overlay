# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3 cmake

DESCRIPTION="VERY experimental Nintendo Switch 2 emulator"
HOMEPAGE="https://github.com/zortos293/Lichii/"
EGIT_REPO_URI="https://github.com/zortos293/Lichii.git"
EGIT_SUBMODULES=( )

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"

RDEPEND="app-arch/lz4
		 app-arch/unzip
		 app-arch/zstd
		 dev-libs/boost
		 dev-libs/libfmt
		 dev-libs/libusb
		 dev-libs/mcl
		 dev-libs/openssl
		 dev-libs/quazip
		 dev-libs/sirit
		 dev-libs/xbyak
		 dev-python/zbic
		 dev-cpp/nlohmann_json
		 dev-cpp/simpleini
		 dev-qt/qtbase:6[network,concurrent,dbus,gui,widgets]
		 dev-qt/qtcharts
		 dev-util/spirv-tools
		 dev-util/spirv-headers
		 dev-util/vulkan-headers
		 dev-util/vulkan-utility-libraries
		 dev-util/glslang
		 net-libs/enet
		 media-gfx/renderdoc
		 media-libs/cubeb
		 media-libs/libsdl3[vulkan,udev,opengl]
		 media-libs/libva
		 media-libs/opus
		 media-libs/VulkanMemoryAllocator
		 media-video/ffmpeg
		 virtual/zlib
		 test? ( dev-cpp/catch
				 dev-libs/oaknut )"
DEPEND="${RDEPEND}"
BDEPEND=""

PATCHES=( "${FILESDIR}/remove_gamemode.patch" )

src_unpack() {
	git-r3_src_unpack

	local ZBIC_REPO_URI="https://github.com/kinnay/zbic.git"
	git-r3_fetch "${ZBIC_REPO_URI}" HEAD zbic
	git-r3_checkout "${ZBIC_REPO_URI}" "${WORKDIR}/zbic" zbic

	local FROZEN_REPO_URI="https://github.com/serge-sans-paille/frozen.git"
	git-r3_fetch "${FROZEN_REPO_URI}" HEAD frozen
	git-r3_checkout "${FROZEN_REPO_URI}" "${WORKDIR}/frozen" frozen

	local RESHADE_REPO_URI="https://github.com/crosire/reshade.git"
	git-r3_fetch "${RESHADE_REPO_URI}" HEAD reshade
	git-r3_checkout "${RESHADE_REPO_URI}" "${WORKDIR}/reshade" reshade
}

src_prepare() {
	sed -i -e 's:set(zstd_FORCE_BUNDLED ON):set(zstd_FORCE_BUNDLED OFF):' \
		"${S}/CMakeLists.txt" || die
	sed -i -e 's/"bundled": true,/"bundled": false,/'\
		"${S}/cpmfile.json" || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		"-DYUZU_USE_EXTERNAL_FFMPEG=OFF"
		"-DYUZU_USE_EXTERNAL_FFMPEG=OFF"
		"-DYUZU_USE_BUNDLED_SDL2=OFF"
		"-DYUZU_TESTS=$(usex test ON OFF)"
		"-DYUZU_DYNAMIC_TESTS=$(usex test ON OFF)"
		"-DYUZU_USE_CPM=OFF"
		"-DCPMUTIL_FORCE_SYSTEM=ON"
		"-DENABLE_UPDATE_CHECKER=OFF"
		"-DENABLE_WEB_SERVICE=OFF"
		"-DYUZU_TZDB_PATH=${EPREFIX}/usr/share"
		"-Dzbic_FORCE_BUNDLED=ON"
		"-Dzbic_CUSTOM_DIR=${WORKDIR}/zbic"
		"-Dfrozen_FORCE_BUNDLED=ON"
		"-Dfrozen_CUSTOM_DIR=${WORKDIR}/frozen"
		"-Dreshade_FORCE_BUNDLED=ON"
		"-Dreshade_CUSTOM_DIR=${WORKDIR}/reshade"
	)
	cmake_src_configure
}
