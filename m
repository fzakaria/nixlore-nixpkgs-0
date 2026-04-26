From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] darwin.sourceRelease: 14.4/15.4/15.6 -> 26.3
Date: Sun, 26 Apr 2026 01:00:25 +0000
Message-ID: <511211.rc3142804529@nixpkgs.nixlore.dev>
In-Reply-To: <511211.patch.79d1a1dbd587@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev> <511211.patch.79d1a1dbd587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211#discussion_r3142804529
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0001-Disable-kdebug-trace.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0001-Disable-kdebug-trace.patch
> @@ -1,5 +1,14 @@
> +From b37141e26eb2f3c5c383d7c29e8a7a7362f822ae Mon Sep 17 00:00:00 2001
> +From: Randy Eckenrode <randy@largeandhighquality.com>
> +Date: Fri, 10 Apr 2026 19:45:22 -0400
> +Subject: [PATCH] Disable-kdebug-trace

(Similarly for this patch subject line; won’t repeat for any further instances.)
