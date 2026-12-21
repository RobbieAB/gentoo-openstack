# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="Angular-FileUpload 12.2.13 (XStatic packaging standard)"
HOMEPAGE="
	https://github.com/danialfarid/angular-file-upload
	https://pypi.org/project/xstatic-angular-fileupload/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="${PYTHON_DEPS}"
