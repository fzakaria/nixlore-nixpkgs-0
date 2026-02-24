From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mautrix: 0.20.8 -> 0.21.0
Date: Tue, 24 Feb 2026 11:47:46 +0000
Message-ID: <475256.c3951169715@nixpkgs.nixlore.dev>
In-Reply-To: <475256@nixpkgs.nixlore.dev>
References: <475256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475256#issuecomment-3951169715
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/482364


I think this broke the package (missing base58 error) `python3.13-mautrix> E   ModuleNotFoundError: No module named 'base58'`
