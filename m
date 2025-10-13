From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc924Binary: drop
Date: Mon, 13 Oct 2025 19:59:28 +0000
Message-ID: <440976.r3332900895@nixpkgs.nixlore.dev>
In-Reply-To: <440976@nixpkgs.nixlore.dev>
References: <440976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440976#pullrequestreview-3332900895
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested:
- ✔️ x86_64-linux
- ✔️ x86_64-linux musl
- ✔️ aarch64-linux
- ✔️ i686-linux
- ✔️ aarch64-darwin

Beautiful.

(Edit: to clarify, I tested the bootstrap path on master to avoid rebuilds)

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
