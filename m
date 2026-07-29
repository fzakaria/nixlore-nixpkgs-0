From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ultralytics: fix build
Date: Wed, 29 Jul 2026 00:06:30 +0000
Message-ID: <546514.c5111114914@nixpkgs.nixlore.dev>
In-Reply-To: <546514@nixpkgs.nixlore.dev>
References: <546514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546514#issuecomment-5111114914
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonRelaxDeps` surely does not do the trick. 

https://github.com/NixOS/nixpkgs/blob/bc18d562a3c2f1c9e98efd27b4fa0e58efd6f4a0/doc/languages-frameworks/python.section.md#L1531-L1534
