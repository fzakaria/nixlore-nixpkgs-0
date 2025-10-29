From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn: fix eval
Date: Wed, 29 Oct 2025 14:41:25 +0000
Message-ID: <456734.c3461945139@nixpkgs.nixlore.dev>
In-Reply-To: <456734@nixpkgs.nixlore.dev>
References: <456734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456734#issuecomment-3461945139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A nixosTests.initrd-network-openvpn` now evals again.
