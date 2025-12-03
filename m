From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2loopback: Add update script and update to latest version (0.15.3). Fixes Linux 6.18 build.
Date: Wed, 03 Dec 2025 19:51:27 +0000
Message-ID: <467572.c3608577693@nixpkgs.nixlore.dev>
In-Reply-To: <467572@nixpkgs.nixlore.dev>
References: <467572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467572#issuecomment-3608577693
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran `nix-build -v --attr linuxPackages.v4l2loopback` and it passed.
