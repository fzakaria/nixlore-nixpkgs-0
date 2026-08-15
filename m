From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Sat, 15 Aug 2026 10:31:03 +0000
Message-ID: <511735.rc3789189352@nixpkgs.nixlore.dev>
In-Reply-To: <511735.rc3157778258@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev> <511735.rc3157778258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#discussion_r3789189352
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix

The shared Electron change is no longer in this PR; the desktop package handles its system-Electron path locally.
