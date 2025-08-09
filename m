From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.49.0 -> 0.54.0 + split up + relicense
Date: Sat, 09 Aug 2025 13:39:14 +0000
Message-ID: <431976.rc2264710634@nixpkgs.nixlore.dev>
In-Reply-To: <431976.rc2264679314@nixpkgs.nixlore.dev>
References: <431976@nixpkgs.nixlore.dev> <431976.rc2264679314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431976#discussion_r2264710634
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -94,6 +96,7 @@
>  
>  - `versionCheckHook`: Packages that previously relied solely on `pname` to locate the program used to version check, but have a differing `meta.mainProgram` entry, might now fail.
>  
> +- added `netbird-upload` & `netbird-relay` packages,

i'll drop it then
