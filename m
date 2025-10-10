From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Fri, 10 Oct 2025 17:31:46 +0000
Message-ID: <450602.r3324865462@nixpkgs.nixlore.dev>
In-Reply-To: <450602@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#pullrequestreview-3324865462
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nearly 800 rebuilds, it might be worth targeting staging. We can probably get away with master if there's some urgency.

The diff SGTM though.
