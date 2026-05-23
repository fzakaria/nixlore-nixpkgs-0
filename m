From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at 1.1.4
Date: Sat, 23 May 2026 10:23:47 +0000
Message-ID: <516412.rc3292580610@nixpkgs.nixlore.dev>
In-Reply-To: <516412.rc3291636008@nixpkgs.nixlore.dev>
References: <516412@nixpkgs.nixlore.dev> <516412.rc3291636008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516412#discussion_r3292580610
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,

Your proposed changes contained \r, just letting you know - you may have your editor misconfigured.
