# gentoo-openstack

A Gentoo overlay packaging the OpenStack services needed to run a basic
OpenStack cloud: VM lifecycle (Nova), networking (Neutron), block storage
(Cinder), images (Glance), identity (Keystone), resource placement
(Placement), and the web dashboard (Horizon).

## Usage

Add the overlay to `/etc/portage/repos.conf`:

    [gentoo-openstack]
    location = /var/db/repos/gentoo-openstack
    masters = gentoo
    auto-sync = false

Then generate the metadata cache and (thin) Manifests before the first merge:

    egencache --repo=gentoo-openstack --update --update-manifests

After adding or removing ebuilds, regenerate the Manifests as well:

    egencache --repo=gentoo-openstack --update-manifests

## Packages

| Package                | Version | Role                                        |
|------------------------|---------|---------------------------------------------|
| net-misc/keystone      | 30.0.0  | OpenStack Identity service                  |
| net-misc/nova          | 34.1.0  | OpenStack Compute service                   |
| net-misc/neutron       | 29.0.0  | OpenStack Networking service                |
| net-misc/cinder        | 29.3.0  | OpenStack Block Storage service             |
| net-misc/glance        | 33.0.0  | OpenStack Image service                     |
| net-misc/placement     | 16.0.0  | OpenStack Placement service                 |
| www-apps/horizon       | 27.0.0  | Django-based web dashboard for OpenStack    |
| acct-user/&lt;svc&gt;      | 0       | Service accounts (dynamically allocated IDs)|
| acct-group/&lt;svc&gt;     | 0       | Service groups (dynamically allocated IDs)  |

`<svc>` is one of keystone, nova, neutron, cinder, glance, placement,
horizon.

### Installed systemd units

No unit is enabled automatically; enable what each node role needs (the
`pkg_postinst` of each package documents the split).

| Package   | Units                                                                                             |
|-----------|---------------------------------------------------------------------------------------------------|
| keystone  | keystone-api (uwsgi)                                                                              |
| nova      | nova-api, nova-api-metadata (uwsgi); nova-compute, nova-conductor, nova-scheduler, nova-novncproxy|
| neutron   | neutron-api (uwsgi); neutron-rpc-server, neutron-periodic-workers, neutron-openvswitch-agent, neutron-dhcp-agent, neutron-l3-agent, neutron-metadata-agent |
| cinder    | cinder-api, cinder-scheduler, cinder-volume, cinder-backup                                        |
| glance    | glance-api, glance-scrubber                                                                       |
| placement | placement-api (uwsgi)                                                                             |
| horizon   | horizon (uwsgi; can be ignored when deploying under Apache/mod_wsgi)                              |

WSGI-only APIs (keystone, nova, neutron, placement, horizon) are served by
`www-servers/uwsgi`; make sure it is built with `USE=python`.

## Client libraries and the openstack CLI

The service client libraries and the unified command-line client are
**not** part of this overlay: the main Gentoo tree already packages them
at the current upstream versions, and repackaging the same Python modules
under different package names would collide.  The service ebuilds depend
on the tree's atoms:

| Tree package                        | Version | Provides            |
|-------------------------------------|---------|---------------------|
| dev-python/python-keystoneclient    | 6.0.0   | Keystone client lib |
| dev-python/python-glanceclient      | 4.14.0  | Glance client lib   |
| dev-python/python-novaclient        | 18.13.1 | Nova client lib     |
| dev-python/python-neutronclient     | 14.1.0  | Neutron client lib  |
| dev-python/python-cinderclient      | 9.10.0  | Cinder client lib   |
| dev-python/python-openstackclient   | 10.7.0  | `openstack` CLI     |

## Python compatibility

Upstream requires Python >= 3.11, but the OpenStack client libraries in
the main tree only support Python 3.12 and newer.  Packages in this
overlay are therefore restricted to `python3_12` and `python3_13`.
The service packages use single-implementation builds (select one via
`PYTHON_SINGLE_TARGET`); the Python library packages use multi-implementation
builds (select them via `PYTHON_TARGETS`).

## Dependency closure

The overlay includes 73 Python ebuilds for dependencies which are absent
from the main Gentoo tree.  They cover the Oslo libraries, OpenStack
middleware and clients, Neutron and Cinder libraries, Horizon's Django
packages, and the required `dev-python/xstatic-*` packages.  The remaining
dependencies are supplied by the main tree, including keystoneauth1,
openstacksdk, osc-lib, oslo-config, oslo-context, oslo-i18n, oslo-log,
oslo-serialization, oslo-utils, ovs, django, sqlalchemy, webob, requests,
and stevedore.

The dependency atoms and version bounds in the service and Python ebuilds
have been checked against both repositories.  The seven service ebuilds require
exactly one database backend, selected with the `mysql` or `postgres` USE flag.
Messaging transports and node-role-specific packages remain administrator
choices as described below.

## Other notes

* The seven service packages require exactly one of `dev-db/mysql` or
  `dev-db/postgresql`. Set `USE="mysql"` or `USE="postgres"` for each package
  (or globally) to select the desired backend. The messaging transport
  (e.g. `net-misc/rabbitmq-server`) remains an administrator choice and is not
  a hard dependency.
* Node-role specific packages (e.g. `app-emulation/libvirt` for compute
  nodes, `net-misc/openvswitch` for OVS agents, storage-backend packages
  for cinder-volume) are not hard dependencies either.
* Glance ships working default configurations in `/etc/glance/`; the
  other services need their main configuration created from the samples
  at `https://docs.openstack.org/<service>/latest/configuration/`
  (rootwrap and logging samples are installed by the ebuilds).
* Service packages are keyworded `~amd64 ~arm64 ~ppc64`; account and group
  packages inherit their eclasses' keywords. The ebuilds have not been
  build-tested on a live system yet.

## Maintainer

RobbieAB (<1799364+RobbieAB@users.noreply.github.com>)