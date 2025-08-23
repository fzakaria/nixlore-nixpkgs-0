From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lsp-tree-sitter: 0.0.17 -> 0.0.18, unbreak
Date: Sat, 23 Aug 2025 17:23:04 +0000
Message-ID: <435923.c3217196285@nixpkgs.nixlore.dev>
In-Reply-To: <435923@nixpkgs.nixlore.dev>
References: <435923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435923#issuecomment-3217196285
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/431074 seems to have updated `python313Packages.lsprotocol` in afec46afffb5a8b12ddc451e951d2a69d24a8d3f, not sure what the best fix is: a revert has `lsprotocol` fail... cc @mweinelt i guess, you had "fun" with this batch of python updates already.
