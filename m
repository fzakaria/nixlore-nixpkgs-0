From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma6: add qrca support for plasma-nm
Date: Sat, 04 Apr 2026 21:35:34 +0000
Message-ID: <506756.rc3036076694@nixpkgs.nixlore.dev>
In-Reply-To: <506756.rc3036056337@nixpkgs.nixlore.dev>
References: <506756@nixpkgs.nixlore.dev> <506756.rc3036056337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506756#discussion_r3036076694
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix

I'm pretty sure it's in the closure already, so having it in excludePackages doesn't really make sense.
