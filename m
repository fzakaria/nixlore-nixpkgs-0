From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] phosh: 0.44.1 -> 0.48.0
Date: Tue, 26 Aug 2025 15:15:43 +0000
Message-ID: <433732.rc2301334517@nixpkgs.nixlore.dev>
In-Reply-To: <433732.patch.97c7fb1c7f16@nixpkgs.nixlore.dev>
References: <433732@nixpkgs.nixlore.dev> <433732.patch.97c7fb1c7f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433732#discussion_r2301334517
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -97,10 +121,16 @@ stdenv.mkDerivation (finalAttrs: {
>    # Temporarily disabled - Test is broken (SIGABRT)
>    doCheck = false;

Is this still true
