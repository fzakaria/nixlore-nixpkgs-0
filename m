From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-initrd-ng: fails on NixOS 26.05+ due to ncurses 6.6 case-hack broken symlinks in initrd
Date: Fri, 07 Aug 2026 09:24:06 +0000
Message-ID: <550124.c5215263242@nixpkgs.nixlore.dev>
In-Reply-To: <550124@nixpkgs.nixlore.dev>
References: <550124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550124#issuecomment-5215263242
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, but I also don't think make-initrd-ng really should care about casehack.
