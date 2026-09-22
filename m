From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cosmic-launcher,xdg-desktop-portal-cosmic}: add support for configuring HW accel
Date: Tue, 22 Sep 2026 05:29:47 +0000
Message-ID: <565709.c5771659687@nixpkgs.nixlore.dev>
In-Reply-To: <565709@nixpkgs.nixlore.dev>
References: <565709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565709#issuecomment-5771659687
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll submit a follow-up PR then because it absolutely does make a _very_ noticeable difference on my old setup (Thinkpad t480s). Less of a difference on my M1 Macbook (Asahi) but even then the software-rendered cosmic-launcher just feels that tiny bit more sluggish.

I won't update this PR just because I'd like to get _it_ merged quickly so I can clean up my global overlays (I've let too much stuff accumulate in it, I think I've got around 6 packages not in nixpkgs and a couple dozen patches / build tweaks to random projects, this at least lets me make it a simple `.override`)
