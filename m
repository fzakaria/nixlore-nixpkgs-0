From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Fri, 02 Oct 2026 19:16:26 +0000
Message-ID: <559244.c5959676960@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5959676960
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The udev socket is fine though. We already have those linked: https://github.com/NixOS/nixpkgs/blob/624a0c72b2b25e1c99a068cdc608eef9f4eb231d/nixos/modules/system/boot/systemd.nix#L66-L68
