From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tree-sitter-orgmode: fix build with strictDeps
Date: Sun, 25 Jan 2026 15:02:40 +0000
Message-ID: <483635.c3796808516@nixpkgs.nixlore.dev>
In-Reply-To: <483635@nixpkgs.nixlore.dev>
References: <483635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483635#issuecomment-3796808516
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've marked the 5.5 as broken to avoid nixpkgs-review lisitng those versions. Ideally upstream projects would mark their rockspecs compatible with 5.1 only but it's probably easier to do it ourselves here. Merging since I have a follow up PR for orgmode.
