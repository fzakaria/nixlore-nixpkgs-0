From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: add dns option
Date: Sat, 06 Sep 2025 14:31:47 +0000
Message-ID: <430850.r3192901386@nixpkgs.nixlore.dev>
In-Reply-To: <430850@nixpkgs.nixlore.dev>
References: <430850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430850#pullrequestreview-3192901386
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not too familiar with either of these modules, but this seems fine to me. `nix build .#nixosTests.systemd-resolved` is happy too.

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
