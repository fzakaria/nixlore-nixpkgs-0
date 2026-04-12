From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc: relax native requirement with 'canExecute'
Date: Sun, 12 Apr 2026 22:43:55 +0000
Message-ID: <508737.c4232903682@nixpkgs.nixlore.dev>
In-Reply-To: <508737@nixpkgs.nixlore.dev>
References: <508737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508737#issuecomment-4232903682
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we expect `pkgsStatic.ghc` to work the same on Darwin? If so, should it block this PR?

EDIT: forgot to mention 'Darwin'
