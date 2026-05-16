From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: enable __structuredAttrs
Date: Sat, 16 May 2026 21:39:42 +0000
Message-ID: <517450.c4468250927@nixpkgs.nixlore.dev>
In-Reply-To: <517450@nixpkgs.nixlore.dev>
References: <517450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517450#issuecomment-4468250927
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, removed the mbedtls_2 alias as it has been dropped anyway, and `top-level/aliases.nix` complains about it being in top-packages.nix

... and actually removed 2.nix this time
