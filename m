From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.4 -> 30.2
Date: Wed, 10 Sep 2025 22:02:41 +0000
Message-ID: <440245.rc2338016130@nixpkgs.nixlore.dev>
In-Reply-To: <440245.patch.0919966ec74f@nixpkgs.nixlore.dev>
References: <440245@nixpkgs.nixlore.dev> <440245.patch.0919966ec74f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440245#discussion_r2338016130
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -125,6 +125,8 @@
>  
>  - `pulsemeeter` has been updated to `2.0.0`. The configuration file from older versions has to be deleted. For more information and instructions see the [v2.0.0 changelog entry](https://github.com/theRealCarneiro/pulsemeeter/releases/tag/v2.0.0).
>  
> +- `emacs-macport` has been moved to a fork of Mitsuharu Yamamoto's patched source code starting with Emacs v30 as the original project seems to be currently dormant. All older versions of this package have been dropped.

Maybe also mention that there are breaking changes between v29 and v30?
