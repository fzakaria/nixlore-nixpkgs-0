From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_hieroglyphic_2.1.0_=E2=86=92_2.2.0?=
Date: Sat, 15 Nov 2025 08:56:41 +0000
Message-ID: <458018.c3536224372@nixpkgs.nixlore.dev>
In-Reply-To: <458018@nixpkgs.nixlore.dev>
References: <458018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458018#issuecomment-3536224372
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The latest release requires _GTK ≥ 4.20.0_

Afaik, this should be satisfied now, since #440720 supersedes #444650 and [has been merged into `nixos-unstable` branch](https://github.com/NixOS/nixpkgs/blame/c5ae371f1a6a7fd27823bc500d9390b38c05fa55/pkgs/development/libraries/gtk/4.x.nix#L72)
