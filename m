From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.fastnumbers: 5.1.0 -> 5.1.1
Date: Tue, 23 Sep 2025 12:02:44 +0000
Message-ID: <445440.c3323714504@nixpkgs.nixlore.dev>
In-Reply-To: <445440@nixpkgs.nixlore.dev>
References: <445440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445440#issuecomment-3323714504
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445440`
Commit: `7df06b00f0e193e79232a094891e57bc13615c2d`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- skytemple
- skytemple.dist

  :x: 22 packages failed to build:

- beetsPackages.audible
- beetsPackages.audible.dist
- beetsPackages.filetote
- beetsPackages.filetote.dist
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- python313Packages.atopile
- python313Packages.atopile.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- upsies
- upsies.dist

  :white_check_mark: 152 packages built:

- calibre-web
- calibre-web.dist
- comic-mandown
- comic-mandown.dist
- cum
- cum.dist
- i3-resurrect
- i3-resurrect.dist
- kcc
- kcc.dist
- komikku
- mokuro
- mokuro.dist
- multiqc
- multiqc.dist
- octodns
- octodns-providers.bind
- octodns-providers.bind.dist
- octodns-providers.cloudflare
- octodns-providers.cloudflare.dist
- octodns-providers.ddns
- octodns-providers.ddns.dist
- octodns-providers.gandi
- octodns-providers.gandi.dist
- octodns-providers.hetzner
- octodns-providers.hetzner.dist
- octodns-providers.ovh
- octodns-providers.ovh.dist
- octodns-providers.powerdns
- octodns-providers.powerdns.dist
- octodns-providers.transip
- octodns-providers.transip.dist
- octodns.dist
- pandoc-include
- pandoc-include.dist
- paperwork
- paperwork.dist
- playonlinux
- pyocd (python313Packages.pyocd)
- pyocd.dist (python313Packages.pyocd.dist)
- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.apeye-core
- python312Packages.apeye-core.dist
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.consolekit
- python312Packages.consolekit.dist
- python312Packages.dist-meta
- python312Packages.dist-meta.dist
- python312Packages.dom-toml
- python312Packages.dom-toml.dist
- python312Packages.domdf-python-tools
- python312Packages.domdf-python-tools.dist
- python312Packages.fastnumbers
- python312Packages.fastnumbers.dist
- python312Packages.mandown
- python312Packages.mandown.dist
- python312Packages.mkdocs-awesome-nav
- python312Packages.mkdocs-awesome-nav.dist
- python312Packages.natsort
- python312Packages.natsort.dist
- python312Packages.nikola
- python312Packages.nikola.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.pyocd
- python312Packages.pyocd-pemicro
- python312Packages.pyocd-pemicro.dist
- python312Packages.pyocd.dist
- python312Packages.pyproject-parser
- python312Packages.pyproject-parser.dist
- python312Packages.scanpy
- python312Packages.scanpy.dist
- python312Packages.scikit-bio
- python312Packages.scikit-bio.dist
- python312Packages.sdjson
- python312Packages.sdjson.dist
- python312Packages.seedir
- python312Packages.seedir.dist
- python312Packages.shippinglabel
- python312Packages.shippinglabel.dist
- python312Packages.spsdk
- python312Packages.spsdk-pyocd
- python312Packages.spsdk-pyocd.dist
- python312Packages.spsdk.dist
- python312Packages.whey
- python312Packages.whey-pth
- python312Packages.whey-pth.dist
- python312Packages.whey.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.apeye-core
- python313Packages.apeye-core.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.consolekit
- python313Packages.consolekit.dist
- python313Packages.dist-meta
- python313Packages.dist-meta.dist
- python313Packages.dom-toml
- python313Packages.dom-toml.dist
- python313Packages.domdf-python-tools
- python313Packages.domdf-python-tools.dist
- python313Packages.fastnumbers
- python313Packages.fastnumbers.dist
- python313Packages.mandown
- python313Packages.mandown.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.natsort
- python313Packages.natsort.dist
- python313Packages.nikola
- python313Packages.nikola.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.pyocd-pemicro
- python313Packages.pyocd-pemicro.dist
- python313Packages.pyproject-parser
- python313Packages.pyproject-parser.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.sdjson
- python313Packages.sdjson.dist
- python313Packages.seedir
- python313Packages.seedir.dist
- python313Packages.shippinglabel
- python313Packages.shippinglabel.dist
- python313Packages.spsdk
- python313Packages.spsdk-pyocd
- python313Packages.spsdk-pyocd.dist
- python313Packages.spsdk.dist
- python313Packages.whey
- python313Packages.whey-pth
- python313Packages.whey-pth.dist
- python313Packages.whey.dist
- render50
- render50.dist
- rimsort
- sigal
- sigal.dist
- stig
- stig.dist
- streamcontroller
- tauon
- tauon.dist
