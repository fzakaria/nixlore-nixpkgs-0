From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.7 -> 0.8.2
Date: Thu, 14 Aug 2025 09:15:54 +0000
Message-ID: <432666.rc2276045901@nixpkgs.nixlore.dev>
In-Reply-To: <432666.patch.3e9c061f090b@nixpkgs.nixlore.dev>
References: <432666@nixpkgs.nixlore.dev> <432666.patch.3e9c061f090b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432666#discussion_r2276045901
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-rs/unbounded-shifts.patch b/pkgs/by-name/cl/clash-rs/unbounded-shifts.patch
> @@ -1,12 +1,10 @@
> -diff --git a/clash_lib/src/lib.rs b/clash_lib/src/lib.rs
> -index 6ada034..420e465 100644
> ---- a/clash_lib/src/lib.rs
> -+++ b/clash_lib/src/lib.rs
> +--- a/clash-lib/src/lib.rs

Looks like the patch is orphaned?
