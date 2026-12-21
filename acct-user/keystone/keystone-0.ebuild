# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

ACCT_USER_GROUPS=( keystone )
ACCT_USER_HOME=/var/lib/keystone
ACCT_USER_ID=-1

inherit acct-user

acct-user_add_deps

DESCRIPTION="User for net-misc/keystone"