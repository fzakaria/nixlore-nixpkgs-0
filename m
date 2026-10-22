From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frankenphp: 1.12.7 -> 1.13.2
Date: Thu, 22 Oct 2026 13:18:21 +0000
Message-ID: <577351.c6341742198@nixpkgs.nixlore.dev>
In-Reply-To: <577351@nixpkgs.nixlore.dev>
References: <577351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577351#issuecomment-6341742198
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zimbatm/nix-cacert-scan diff:
```diff
-frankenphp-1.12.7       /bin/.frankenphp-wrapped        117 roots       ECC G3
+frankenphp-1.13.2       /bin/.frankenphp-wrapped        114 roots
```
Which I think means success.
