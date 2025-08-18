From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPackages_{21,23,24,25,26}: drop
Date: Mon, 18 Aug 2025 15:52:42 +0000
Message-ID: <434649.rc2282805059@nixpkgs.nixlore.dev>
In-Reply-To: <434649.rc2281424458@nixpkgs.nixlore.dev>
References: <434649@nixpkgs.nixlore.dev> <434649.rc2281424458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434649#discussion_r2282805059
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -73,7 +73,7 @@ rec {
>      config = "armv7a-unknown-linux-androideabi";
>      rust.rustcTarget = "armv7-linux-androideabi";
>      androidSdkVersion = "33";

Done, thanks!
