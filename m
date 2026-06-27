From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot.tmp: also clean /var/tmp on boot when cleanOnBoot is set
Date: Sat, 27 Jun 2026 07:39:32 +0000
Message-ID: <523600.c4815896872@nixpkgs.nixlore.dev>
In-Reply-To: <523600@nixpkgs.nixlore.dev>
References: <523600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523600#issuecomment-4815896872
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, then we just add a line for /var/tmp in the same way as we do for /tmp today and we're done.
