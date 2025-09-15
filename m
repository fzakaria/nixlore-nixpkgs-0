From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Mon, 15 Sep 2025 10:54:54 +0000
Message-ID: <443122.rc2348613306@nixpkgs.nixlore.dev>
In-Reply-To: <443122.patch.13061d0c58bc@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev> <443122.patch.13061d0c58bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#discussion_r2348613306
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/build-kernel-module.nix b/pkgs/build-support/kernel/build-kernel-module.nix

We can add more default values here as needed.

Note that this already supports the `finalAttrs` pattern.
