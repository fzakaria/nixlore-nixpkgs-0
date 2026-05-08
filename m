From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.botan-low: fix `base64Decode` against botan 3.12.0
Date: Fri, 08 May 2026 17:08:27 +0000
Message-ID: <517819.c4408340883@nixpkgs.nixlore.dev>
In-Reply-To: <517819@nixpkgs.nixlore.dev>
References: <517819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517819#issuecomment-4408340883
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to merge this patch, just update the hackage package set, fix is already merged upstream:
https://hackage.haskell.org/package/botan-low-0.2.0.1
