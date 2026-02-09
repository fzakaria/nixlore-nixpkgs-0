From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: fix build on systems with older glibc
Date: Mon, 09 Feb 2026 09:05:14 +0000
Message-ID: <487673.r3772042967@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673#pullrequestreview-3772042967
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No objection to patching shebangs.

This should be done for the other `-binary.nix` files in the same folder, too, I guess.

Also this needs to target the right branch as pointed out by the bot's review comment.
