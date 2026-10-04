From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] libpng: 1.6.58 -> 1.6.59
Date: Sun, 04 Oct 2026 02:26:48 +0000
Message-ID: <570027.c5975773119@nixpkgs.nixlore.dev>
In-Reply-To: <570027@nixpkgs.nixlore.dev>
References: <570027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570027#issuecomment-5975773119
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

built `libpng` on {x86_64,aarch64}-linux and the first libpng in stdenv on aarch64-darwin. and eval *should* succeed this time.
