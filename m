From: "NicoWeio" <NicoWeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rstudio
Date: Wed, 01 Jul 2026 13:08:43 +0000
Message-ID: <536357.c4855253979@nixpkgs.nixlore.dev>
In-Reply-To: <536357@nixpkgs.nixlore.dev>
References: <536357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536357#issuecomment-4855253979
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have yet to verify, but this is probably fixed by https://github.com/NixOS/nixpkgs/pull/536292, specifically https://github.com/NixOS/nixpkgs/pull/536292/commits/b118fdca18955507611b70fdcf4d55a585fd4cbb. A [backport](https://github.com/NixOS/nixpkgs/pull/536698) has been merged as well.
