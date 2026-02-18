From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.stanza: modernize and remove dependencies
Date: Wed, 18 Feb 2026 16:54:57 +0000
Message-ID: <491614.c3921950910@nixpkgs.nixlore.dev>
In-Reply-To: <491614@nixpkgs.nixlore.dev>
References: <491614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491614#issuecomment-3921950910
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I can reproduce with nixpkg-review. This seems to be related to https://github.com/NixOS/nixpkgs/pull/491060, so I'm trying a rebase.

Nope, it still fails. It looks like that PR broke https://hydra.nixos.org/build/321967805.
