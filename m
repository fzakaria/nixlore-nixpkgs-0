From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: Disable AltiVec optimisations on non-ppc64le
Date: Mon, 01 Dec 2025 23:29:53 +0000
Message-ID: <462734.c3599422073@nixpkgs.nixlore.dev>
In-Reply-To: <462734@nixpkgs.nixlore.dev>
References: <462734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462734#issuecomment-3599422073
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, spoons 'n all.

I personally don't need this in 25.11, as I don't have a working ppc64 NixOS system yet. Missing, amongst other things, a GRUB2 capable of booting in an IEEE-1275 environment (+ module changes to support it), build fixes to Mesa, kernel config, … Will prolly be on Debian building stuff on Nixpkgs master for afew more months. ^^*"*

@minijackson, I imagine you won't need this in 25.11 for your ppc64 machines either, if it hasn't been a problem so far?
