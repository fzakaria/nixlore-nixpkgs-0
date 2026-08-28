From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: remove some superfluous definitions of CMAKE_BUILD_TYPE (just the trivial CMAKE_BUILD_TYPE=Release case)
Date: Fri, 28 Aug 2026 18:59:38 +0000
Message-ID: <557230.r5054115631@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230#pullrequestreview-5054115631
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some of these aren't actually as trivial as you make them out to be, those need some extra care. For the intents of this PR, probably just leave them as is and fix them later in dedicated PRs as to not hold up this one with the complexity of three things.
