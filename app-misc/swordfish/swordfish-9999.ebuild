EAPI=8

DESCRIPTION="A pkill-like CLI tool with more control over process management."
HOMEPAGE="https://github.com/Foox-dev/swordfish"

inherit git-r3

EGIT_REPO_URI="https://github.com/Foox-dev/swordfish.git"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS=""

DEPEND="sys-libs/ncurses"
RDEPEND="${DEPEND}"
BDEPEND="dev-vcs/git"

src_compile() {
    emake rel
}

src_install() {
    emake DESTDIR="${D}" PREFIX="/usr" install
    dodoc README.md
    doman docs/swordfish.1
}
