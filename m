From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `kernelModuleMakeFlags` breaks use of `NIX_CFLAGS_COMPILE`
Date: Thu, 29 Jan 2026 14:25:14 +0000
Message-ID: <484935.c3818024149@nixpkgs.nixlore.dev>
In-Reply-To: <484935@nixpkgs.nixlore.dev>
References: <484935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484935#issuecomment-3818024149
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested, but I don't see why KBUILD_CFLAGS+=... or whatever wouldn't work.
