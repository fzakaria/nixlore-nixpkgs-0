From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wl-clipboard: fails to build on aarch64-darwin
Date: Sun, 28 Jun 2026 22:23:01 +0000
Message-ID: <536453.c4827580499@nixpkgs.nixlore.dev>
In-Reply-To: <536453@nixpkgs.nixlore.dev>
References: <536453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536453#issuecomment-4827580499
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `wl-clipboard` supported on any platforms other than linux? I could be wrong, I thought wayland was only supported on `platforms.linux`.

I could also be wrong, but I assume there is some level of support for FreeBSD. In fact, even Sway is supported there: https://github.com/NixOS/nixpkgs/pull/492582
