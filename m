From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lrexlib-pcre: drop
Date: Mon, 03 Aug 2026 19:21:47 +0000
Message-ID: <548558.c5170748904@nixpkgs.nixlore.dev>
In-Reply-To: <548558@nixpkgs.nixlore.dev>
References: <548558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548558#issuecomment-5170748904
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, looking at previous removals (#274865), we used to have an `aliases.nix`, but it was removed in #456468 - see [#456468 (comment)](https://github.com/NixOS/nixpkgs/pull/456468#issuecomment-3601230659).

Thank you for the pointer. 
I  guess i will reverse the removal of the alias file in https://github.com/NixOS/nixpkgs/pull/456468/changes/aeea2cf596aa71c03281ef7fade69c1bc2107bf3 and add lxrelib-pcre to the list later.
