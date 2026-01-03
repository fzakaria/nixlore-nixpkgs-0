From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: XDG_CURRENT_DESKTOP set to start-hyprland when starting with UWSM
Date: Sat, 03 Jan 2026 20:32:08 +0000
Message-ID: <476375.c3707336299@nixpkgs.nixlore.dev>
In-Reply-To: <476375@nixpkgs.nixlore.dev>
References: <476375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476375#issuecomment-3707336299
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, we need to add a `DesktopNames` field to the auto-generated UWSM entry (set to hyprland) in order to fully fix the bug.

Either that or merge https://github.com/NixOS/nixpkgs/pull/474174
