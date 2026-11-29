From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: use a valid version string in boot entries
Date: Sun, 29 Nov 2026 21:59:48 +0000
Message-ID: <584625.c7263318696@nixpkgs.nixlore.dev>
In-Reply-To: <584625@nixpkgs.nixlore.dev>
References: <584625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584625#issuecomment-7263318696
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would this be backportable to 26.11?

Yes, but I want to give it some time on nixos-unstable first. I don't want to backport a change to our main bootloader script to the new release branch just a couple of days before the release.
