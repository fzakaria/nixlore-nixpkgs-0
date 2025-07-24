From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-cash: fix secp256k1 lib name change
Date: Thu, 24 Jul 2025 09:46:42 +0000
Message-ID: <427999.c3112797521@nixpkgs.nixlore.dev>
In-Reply-To: <427999@nixpkgs.nixlore.dev>
References: <427999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427999#issuecomment-3112797521
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I adapted the fix from electrum-ecc, maybe it's not a good idea as well in that package ?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/electrum-ecc/default.nix#L41-L42
