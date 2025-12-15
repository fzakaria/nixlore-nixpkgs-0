From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kernel updates for 2025-12-06
Date: Mon, 15 Dec 2025 06:33:33 +0000
Message-ID: <468543.c3653671324@nixpkgs.nixlore.dev>
In-Reply-To: <468543@nixpkgs.nixlore.dev>
References: <468543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468543#issuecomment-3653671324
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.10 broke, probably by this update, FYI:
25.11: https://hydra.nixos.org/build/316049711/nixlog/3/tail
unstable: same hash for the derivation (which can make this confusing)
