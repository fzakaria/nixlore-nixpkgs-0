From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Mon, 02 Feb 2026 15:31:22 +0000
Message-ID: <466611.rc2754933707@nixpkgs.nixlore.dev>
In-Reply-To: <466611.rc2754697789@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.rc2754697789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2754933707
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/skip-distributable.patch b/pkgs/by-name/pr/processing/skip-distributable.patch
> @@ -0,0 +1,24 @@
> +diff --git a/app/build.gradle.kts b/app/build.gradle.kts

Is 4.5.2 recent enough or would I have to try latest git?

4.5.2 still has the same error.
