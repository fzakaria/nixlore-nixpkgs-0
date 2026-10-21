From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: keep enough to rebuild images from `vmlinux`
Date: Wed, 21 Oct 2026 13:21:42 +0000
Message-ID: <571170.c6317135374@nixpkgs.nixlore.dev>
In-Reply-To: <571170@nixpkgs.nixlore.dev>
References: <571170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571170#issuecomment-6317135374
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this all the config you've got? Including nixos-hardware stuff?

Asking because just that config builds fine for me and the v4l2loopback thing from the logs doesn't seem to be added anywhere in your config.

Tested on nixpkgs rev 191e87d6a88658d67b3c5c5a22762ced3e7d65aa
