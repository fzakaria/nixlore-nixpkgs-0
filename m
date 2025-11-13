From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.swh-perfecthash: remove
Date: Thu, 13 Nov 2025 16:51:49 +0000
Message-ID: <461305.r3460753562@nixpkgs.nixlore.dev>
In-Reply-To: <461305@nixpkgs.nixlore.dev>
References: <461305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461305#pullrequestreview-3460753562
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Add a `throw` to `python-aliases.nix`. It's not the same module name so it shouldn't be an alias.
