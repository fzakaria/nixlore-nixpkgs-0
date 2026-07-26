From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Sun, 26 Jul 2026 13:49:10 +0000
Message-ID: <544993.r4781854319@nixpkgs.nixlore.dev>
In-Reply-To: <544993@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#pullrequestreview-4781854319
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some questions about the maintainer-list.nix entry, and some simplifications I think you can make to the build script by utilizing the default rocq build script logic [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rocq/default.nix)
