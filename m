From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: fix tests on pkgsMusl.pkgsLLVM
Date: Sat, 27 Sep 2025 08:37:07 +0000
Message-ID: <446393.c3341404844@nixpkgs.nixlore.dev>
In-Reply-To: <446393@nixpkgs.nixlore.dev>
References: <446393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446393#issuecomment-3341404844
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you share a reproducer?  pkgsMusl.diffutils builds fine for me on staging-next (as I expected, because it's part of stdenv, so breakage would generally be noticed pretty quickly…)
