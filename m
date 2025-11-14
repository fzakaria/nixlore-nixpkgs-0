From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Fri, 14 Nov 2025 12:56:55 +0000
Message-ID: <459340.c3532609056@nixpkgs.nixlore.dev>
In-Reply-To: <459340@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#issuecomment-3532609056
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see now that you have already pointed that out in a [previous comment](https://github.com/NixOS/nixpkgs/pull/459340#pullrequestreview-3440101020), before I merged this! I'm sorry, I did not fully understand that comment at the time and I wasn't aware at all that a release schedule could hold a PR pointing branch `master`, before the release is fully stamped. Also I did not understand at the time why it was a breaking change, and I was more concerned with the dependencies we were discussing.

Anyway, I still believe this is a very minor breakage, but I won't mind at all if this would be reverted on the release branch.
