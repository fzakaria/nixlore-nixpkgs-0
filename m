From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Wed, 19 Aug 2026 17:34:15 +0000
Message-ID: <544993.c5345762823@nixpkgs.nixlore.dev>
In-Reply-To: <544993@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#issuecomment-5345762823
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the `coqide-server` PR has been merged in master of the `rocq` repo for 9.4, I added a switch for the Opam package name to support that change in the future (inspired from https://github.com/NixOS/nixpkgs/pull/554328).

(+ a rebase)
