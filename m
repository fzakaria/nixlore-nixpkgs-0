From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpnote: 1.25.12 -> 1.25.13
Date: Sat, 30 Aug 2025 15:09:06 +0000
Message-ID: <427982.c3239332463@nixpkgs.nixlore.dev>
In-Reply-To: <427982@nixpkgs.nixlore.dev>
References: <427982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427982#issuecomment-3239332463
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getreu Build failure on darwin can be fixed with `writableTmpDirAsHomeHook`. Maybe you can open a PR to fix it.

Reference: https://github.com/NixOS/nixpkgs/pull/437042#issuecomment-3239323398
