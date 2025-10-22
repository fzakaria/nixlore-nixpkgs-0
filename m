From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0-unstable-2025-07-30 -> 0.0.1-unstable-2025-10-20
Date: Wed, 22 Oct 2025 17:59:38 +0000
Message-ID: <453957.rc2452898019@nixpkgs.nixlore.dev>
In-Reply-To: <453957.rc2451890028@nixpkgs.nixlore.dev>
References: <453957@nixpkgs.nixlore.dev> <453957.rc2451890028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2452898019
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -159,7 +173,6 @@ rustPlatform.buildRustPackage {
>    };
>  
>    meta = {

Correct me if I'm wrong, but I'm not aware of any policies that prevent teams from becoming package maintainers, and by that logic they can only do so after building some level of trust/contribution, the conditions of which aren't exactly clear.

This said, I understand your reluctance, and if the issue is with member activity, that can be solved differently. Plus, I think that it's always good to have more eyes on issues, especially from us, whose mission is to package and maintain as many NGI projects as we can within NixOS.

If you're still not ok with that, please add me as maintainer, so I can start contributing and become aware of any issues going forward.
