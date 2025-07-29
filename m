From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Tue, 29 Jul 2025 20:55:33 +0000
Message-ID: <428972.c3134047650@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3134047650
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ik this has already been merged, and it's probably too little too late, but I actually like having stuff on tty7 as that way I can see the boot screen info if anything goes wrong. Sure you can just use journalctl, but the graphic on the boot up screen isn't the same.
