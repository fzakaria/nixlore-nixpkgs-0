From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "workflows/eval: disable swap"
Date: Sat, 09 Aug 2025 15:25:11 +0000
Message-ID: <432286.c3171684327@nixpkgs.nixlore.dev>
In-Reply-To: <432286@nixpkgs.nixlore.dev>
References: <432286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432286#issuecomment-3171684327
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One PR where we hit this was #428706. Another one was, when I tested all Lix / Nix versions on updates to `ci/pinned.json` and then Lix started to swap.
