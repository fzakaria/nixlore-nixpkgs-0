From: "xmnlz" <xmnlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: fix desktop entry wrapper
Date: Wed, 06 May 2026 12:51:34 +0000
Message-ID: <514596.rc3195531241@nixpkgs.nixlore.dev>
In-Reply-To: <514596.rc3195366132@nixpkgs.nixlore.dev>
References: <514596@nixpkgs.nixlore.dev> <514596.rc3195366132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514596#discussion_r3195531241
X-GitHub-Login: xmnlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/0003-remove-desktop-entry.patch b/pkgs/by-name/an/anytype/0003-remove-desktop-entry.patch
> @@ -0,0 +1,23 @@
> [...]
> +@@ -371,4 +373,4 @@ class Util {
> + 
> + };
> + 
> +-module.exports = new Util();
> +\ No newline at end of file
> ++module.exports = new Util();
> +

Updated, thanks
