From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems, nixos/ldso, nix-ld, ld-audit-search-mod: use the expanded dynamic linker path
Date: Mon, 07 Dec 2026 03:25:47 +0000
Message-ID: <598019.r6215219811@nixpkgs.nixlore.dev>
In-Reply-To: <598019@nixpkgs.nixlore.dev>
References: <598019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598019#pullrequestreview-6215219811
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Assuming the nixos tests pass, and the musl basename provided is correct (I'm going to give you the benefit of the doubt on that one, haven't dealt with musl myself), the nixos/ldso changes look good to me, aside from the minor requested change.
