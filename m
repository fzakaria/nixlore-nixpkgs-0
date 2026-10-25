From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: prepend target triple to pkg-config calls when cross
Date: Sun, 25 Oct 2026 19:48:05 +0000
Message-ID: <560025.c6402343218@nixpkgs.nixlore.dev>
In-Reply-To: <560025@nixpkgs.nixlore.dev>
References: <560025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560025#issuecomment-6402343218
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tnias ***@***.***> writes:

> @tnias approved this pull request.
>
> This also fixes building `pkgsLLVM.execline`.

OK, so how can we get this merged? Or some other fix - I don't mind -
but execline (and therefore none of s6) doesn't currently cross-compile
