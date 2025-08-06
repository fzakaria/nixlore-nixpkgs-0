From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert ".devcontainer: nixfmt-rfc-style -> nixfmt"
Date: Wed, 06 Aug 2025 19:11:07 +0000
Message-ID: <431258.c3161291172@nixpkgs.nixlore.dev>
In-Reply-To: <431258@nixpkgs.nixlore.dev>
References: <431258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431258#issuecomment-3161291172
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this can be changed whenever the `nixfmt` in the container at https://github.com/devcontainers/features/pkgs/container/features%2Fnix is the same as `nixfmt-rfc-style`. Since the last release was 4 months ago, this is unlikely to be the case right now.
