From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{pcre-light,regex-pcre}: mark broken
Date: Sat, 31 Oct 2026 22:25:05 +0000
Message-ID: <581507.c6549951713@nixpkgs.nixlore.dev>
In-Reply-To: <581507@nixpkgs.nixlore.dev>
References: <581507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581507#issuecomment-6549951713
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the feeling I pick up unrelated changes through `maintainers/scripts/haskell/regenerate-hackage-packages.sh` either way? Anyways, I ran it again with `--fast` this time to leave out the large number of unrelated transitive broken packages.
