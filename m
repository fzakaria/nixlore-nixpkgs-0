From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Thu, 03 Sep 2026 18:48:15 +0000
Message-ID: <554366.rc3927648525@nixpkgs.nixlore.dev>
In-Reply-To: <554366.rc3927365577@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.rc3927365577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3927648525
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix

It works well and is required for the expiry feature. But I'm thinking of moving the expiry feature to a follow up PR, this moves along with it.
