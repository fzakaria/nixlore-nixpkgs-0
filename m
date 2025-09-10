From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Wed, 10 Sep 2025 19:11:22 +0000
Message-ID: <426260.rc2337671168@nixpkgs.nixlore.dev>
In-Reply-To: <426260.patch.db848140ebc7@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev> <426260.patch.db848140ebc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#discussion_r2337671168
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -265,7 +185,6 @@ lib.makeExtensible (self: {
>    };
>  
>    latest = self.lix_2_93;
> -

should be dropped off the PR
