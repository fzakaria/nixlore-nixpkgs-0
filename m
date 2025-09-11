From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: Fix support for multiple flags in CFLAGS_EXTRAS
Date: Thu, 11 Sep 2025 14:16:32 +0000
Message-ID: <441438.c3281002172@nixpkgs.nixlore.dev>
In-Reply-To: <441438@nixpkgs.nixlore.dev>
References: <441438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441438#issuecomment-3281002172
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be able to try keeping `makeFlags` and enabling `__structuredAttrs` instead to see if that works?

Works, switched to that instead.
