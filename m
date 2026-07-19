From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-enso-os-greeter: drop
Date: Sun, 19 Jul 2026 12:24:59 +0000
Message-ID: <543492.rc3610541084@nixpkgs.nixlore.dev>
In-Reply-To: <543492.rc3610537264@nixpkgs.nixlore.dev>
References: <543492@nixpkgs.nixlore.dev> <543492.rc3610537264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543492#discussion_r3610541084
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix

Would you mind helping me with this? It's not that obvious to me where to add a `mkRemovedOption` in this case.
