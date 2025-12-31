From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swt
Date: Wed, 31 Dec 2025 15:01:29 +0000
Message-ID: <459322.c3702351240@nixpkgs.nixlore.dev>
In-Reply-To: <459322@nixpkgs.nixlore.dev>
References: <459322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459322#issuecomment-3702351240
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried using latest Nixpkgs with `NIX_CFLAGS_COMPILE = "-std=gnu17 -Wno-error";`?

This works!
