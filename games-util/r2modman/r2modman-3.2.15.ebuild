EAPI=8

DESCRIPTION="A simple and easy to use mod manager for several games using Thunderstore"
HOMEPAGE="https://github.com/ebkr/r2modmanPlus"

SRC_URI="https://github.com/ebkr/r2modmanPlus/releases/download/v${PV}/r2modman-${PV}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
    dev-libs/nss
    x11-libs/gtk+:3
    x11-libs/libnotify
    x11-libs/libXtst
"

S="${WORKDIR}/r2modman-${PV}"

src_install() {
    insinto /opt/r2modman
    doins -r .
    fperms 0755 /opt/r2modman/r2modman
    dosym /opt/r2modman/r2modman /usr/bin/r2modman
}
