From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: fix static build
Date: Fri, 10 Oct 2025 01:51:03 +0000
Message-ID: <441065.c3388010019@nixpkgs.nixlore.dev>
In-Reply-To: <441065@nixpkgs.nixlore.dev>
References: <441065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441065#issuecomment-3388010019
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

any build is broken now with

>  error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `NIX_LDFLAGS` attribute is of type null.
