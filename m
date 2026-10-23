From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Fri, 23 Oct 2026 12:00:48 +0000
Message-ID: <575988.c6364381181@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#issuecomment-6364381181
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mop-u, while at it, could you please check if we still need these lines?

https://github.com/NixOS/nixpkgs/blob/d48bdeb1d4e3a5e192fd4a41b3cfd2f0405ba79c/pkgs/by-name/qu/quartus-prime-lite/package.nix#L92-L104

@GrimmTheShrimp claims there's a good chance we don't need it.
