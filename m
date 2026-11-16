From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: 0.70 -> 0.71
Date: Mon, 16 Nov 2026 11:29:45 +0000
Message-ID: <587356.c6915176086@nixpkgs.nixlore.dev>
In-Reply-To: <587356@nixpkgs.nixlore.dev>
References: <587356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587356#issuecomment-6915176086
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done: this PR now carries the yosys 0.70 -> 0.71 bump (r-ryantm's commit from #587223) plus the `yosys-ghdl` fix, with the patch applied unconditionally. The `yosys-bluespec` and `cynthion` fixes are already merged (#587357, #587358), so nothing else is needed. I'll close #587223.
