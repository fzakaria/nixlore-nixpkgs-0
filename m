From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_5: 5.5.0 -> 5.5.1
Date: Fri, 02 Oct 2026 12:12:33 +0000
Message-ID: <569199.r5391575180@nixpkgs.nixlore.dev>
In-Reply-To: <569199@nixpkgs.nixlore.dev>
References: <569199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569199#pullrequestreview-5391575180
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> --------- Report for 'x86_64-linux' ---------
> 5 packages failed to build:
> hyprlandPlugins.hyprspace hyprlandPlugins.hyprsplit hyprlandPlugins.hyprgrass hyprlandPlugins.imgborders python313Packages.ax-platform

These all fail on `master` too, so no regressions introduced by this PR, afaict.

Reviewed-by: mrcjkb <mrcjkb@users.noreply.github.com>
