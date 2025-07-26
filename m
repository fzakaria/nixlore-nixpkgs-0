From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Sat, 26 Jul 2025 12:09:31 +0000
Message-ID: <428430.c3121713042@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3121713042
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wouldn't the adapter move the first NIX_CFLAGS_LINK to env and the the override add it to top-level ? anyway your example also illustrates it well.
