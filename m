From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qemu-qmp: init at 0.0.3
Date: Wed, 27 Aug 2025 17:24:11 +0000
Message-ID: <437531.c3229088843@nixpkgs.nixlore.dev>
In-Reply-To: <437531@nixpkgs.nixlore.dev>
References: <437531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437531#issuecomment-3229088843
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for a more worked example. We have it packaged in a project and thought it could be useful upstream, and here it is in context and being used.

https://github.com/tiiuae/ghaf/blob/main/packages/python-packages/qemuqmp/package.nix

https://github.com/tiiuae/ghaf/blob/main/packages/python-packages/pci-hotplug/package.nix#L5

https://github.com/tiiuae/ghaf/blob/main/packages/python-packages/pci-hotplug/pci-hotplug/pci_hotplug/main.py#L11
