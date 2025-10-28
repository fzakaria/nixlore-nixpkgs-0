From: "THS-on" <THS-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdk: enable crypto support
Date: Tue, 28 Oct 2025 14:54:41 +0000
Message-ID: <455199.rc2469897191@nixpkgs.nixlore.dev>
In-Reply-To: <455199.patch.efa40191164b@nixpkgs.nixlore.dev>
References: <455199@nixpkgs.nixlore.dev> <455199.patch.efa40191164b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455199#discussion_r2469897191
X-GitHub-Login: THS-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spdk/patches/configure.patch b/pkgs/by-name/sp/spdk/patches/configure.patch
> @@ -0,0 +1,14 @@
> +diff --git a/configure b/configure

This patch is now also in latest upstream: https://github.com/spdk/spdk/commit/c3618c42ac3f6fdfcc9c04e29953fd6cf4f71c11
