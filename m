From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9123: init at 9.12.3
Date: Sat, 27 Dec 2025 18:37:19 +0000
Message-ID: <474597.c3694149118@nixpkgs.nixlore.dev>
In-Reply-To: <474597@nixpkgs.nixlore.dev>
References: <474597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474597#issuecomment-3694149118
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependencies of HLS aren't all available yet, so we should not update the default version before the next h-u iteration.
