From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk: pkgsi686Linux.openjdk is impossible to build without cache
Date: Thu, 05 Nov 2026 21:24:38 +0000
Message-ID: <583680.c6669934793@nixpkgs.nixlore.dev>
In-Reply-To: <583680@nixpkgs.nixlore.dev>
References: <583680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583680#issuecomment-6669934793
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/581666#issuecomment-6556096076

This comment explains the pkgsi686Linux thing. I'll fix that in my fork before upstreaming. An explanations of this phenomena still doesn't solve the fact that you just can't build nixos with 32-bit pipewire from source
