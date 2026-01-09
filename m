From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudsmith-api: 1.8.7 -> 1.11.1
Date: Fri, 09 Jan 2026 07:31:07 +0000
Message-ID: <477246.rc2675146828@nixpkgs.nixlore.dev>
In-Reply-To: <477246.patch.53d7bdb10dd8@nixpkgs.nixlore.dev>
References: <477246@nixpkgs.nixlore.dev> <477246.patch.53d7bdb10dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477246#discussion_r2675146828
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudsmith-cli/package.nix b/pkgs/by-name/cl/cloudsmith-cli/package.nix
> @@ -3,28 +3,18 @@
>    python3Packages,
>    fetchFromGitHub,
>  }:
> -

nit: would love for the newline to stay :D
