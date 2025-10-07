From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 2.2.3 -> 2.3.0
Date: Tue, 07 Oct 2025 16:07:32 +0000
Message-ID: <449169.c3377579852@nixpkgs.nixlore.dev>
In-Reply-To: <449169@nixpkgs.nixlore.dev>
References: <449169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449169#issuecomment-3377579852
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look this morning:
1. I ran `nixpkgs-review` -- see above
2. I built and launched on Debian Bookworm aarch64 using `nix profile install .#sparrow`

I have not:
1. Reviewed the package source code
2. Tested the built App beyond launching and creating an empty wallet.
