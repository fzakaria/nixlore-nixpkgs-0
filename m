From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfixtools: remove
Date: Sun, 16 Aug 2026 13:32:48 +0000
Message-ID: <553098.rc3791861125@nixpkgs.nixlore.dev>
In-Reply-To: <553098.patch.38d99397932d@nixpkgs.nixlore.dev>
References: <553098@nixpkgs.nixlore.dev> <553098.patch.38d99397932d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553098#discussion_r3791861125
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -464,7 +464,7 @@
>  
>  - `services.pds` has been renamed to `services.bluesky-pds`.
>  
> -- `services.pfix-srsd` now automatically integrates with the local Postfix instance, when enabled. This behavior can disabled using the [services.pfix-srsd.configurePostfix](#opt-services.pfix-srsd.configurePostfix) option.

why this change?
