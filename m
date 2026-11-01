From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xnat: rename from xnatpy, unbreak by normalizing pname
Date: Sun, 01 Nov 2026 11:56:15 +0000
Message-ID: <581641.r5727921851@nixpkgs.nixlore.dev>
In-Reply-To: <581641@nixpkgs.nixlore.dev>
References: <581641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581641#pullrequestreview-5727921851
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please move the package to `pkgs/development/python-modules/xnat/default.nix`, using an alias. Name that commit `python314Packages.xnat: rename from xnatpy`.
