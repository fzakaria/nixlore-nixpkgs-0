From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Thu, 11 Jun 2026 17:21:01 +0000
Message-ID: <530025.c4683148242@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#issuecomment-4683148242
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh and I just noticed, please remove changes in pkgs/top-level/python-packages.nix. We moved to a package set recently and the netbox plugin entries in python3Packages are deprecated and will be removed soon.

Removed.
