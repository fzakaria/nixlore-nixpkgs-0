From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Sat, 04 Jul 2026 18:32:40 +0000
Message-ID: <538143.c4883406817@nixpkgs.nixlore.dev>
In-Reply-To: <538143@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#issuecomment-4883406817
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although the existing docs mentioned `nix search` in an illustrative example, treating that as the sole exception changes the function's contract from "warn on instantiate" to "warn on everything except search".

Why else would you want that behaviour?
