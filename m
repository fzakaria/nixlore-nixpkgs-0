From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/udisks2: systemd hardening
Date: Sat, 07 Nov 2026 01:04:55 +0000
Message-ID: <550777.c6700060820@nixpkgs.nixlore.dev>
In-Reply-To: <550777@nixpkgs.nixlore.dev>
References: <550777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550777#issuecomment-6700060820
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking through my system services to harden them. This looks fine, though I do wonder how effective it is since it is running as root. I guess it would prevent an unmotivated attack, or just bugs.
