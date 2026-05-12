From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Tue, 12 May 2026 11:37:27 +0000
Message-ID: <510895.rc3226045044@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3198207709@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3198207709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3226045044
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,198 @@
> +/*

@oluceps, any chance the file in this PR could be relicensed under MIT? That would make it much easier to include in Nixpkgs.
