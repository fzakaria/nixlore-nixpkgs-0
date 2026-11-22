From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: 1.7.12 -> 1.7.14
Date: Sun, 22 Nov 2026 14:46:36 +0000
Message-ID: <590217.r6012857463@nixpkgs.nixlore.dev>
In-Reply-To: <590217@nixpkgs.nixlore.dev>
References: <590217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590217#pullrequestreview-6012857463
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog looks fine, and i don't see any api/abi breaking changes while reading through the diff. built `s2n-tls` on x86_64-linux, aarch64-linux, and aarch64-darwin, and `s2n-tls.tests` on x86_64-linux.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
