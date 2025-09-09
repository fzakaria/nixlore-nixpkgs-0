From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsLLVM.linuxPackages: kernel module fixes
Date: Tue, 09 Sep 2025 12:16:11 +0000
Message-ID: <440075.r3201224022@nixpkgs.nixlore.dev>
In-Reply-To: <440075@nixpkgs.nixlore.dev>
References: <440075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440075#pullrequestreview-3201224022
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Considering nvidia-settings and nvidia-persistenced can be disabled by options, it seems to me plausible to fix them in another PR.

I have users using nvidia from this PR without issues.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
