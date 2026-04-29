From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Don't merge yet] [Backport 25.11] python2Packages.buildPytonPackage: restructure with lib.extendMkDerivation
Date: Wed, 29 Apr 2026 21:56:37 +0000
Message-ID: <514861.c4347833465@nixpkgs.nixlore.dev>
In-Reply-To: <514861@nixpkgs.nixlore.dev>
References: <514861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514861#issuecomment-4347833465
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it worth pushing these cherry-picks into https://github.com/NixOS/nixpkgs/pull/476950, so that we can merge a single atomic backport?

(Of course, cherry-picking with `-x`)
