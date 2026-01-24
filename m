From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-server,gns3-gui: migrate to pkgs/by-name, use `pyproject = true`
Date: Sat, 24 Jan 2026 00:04:35 +0000
Message-ID: <481421.rc2723227898@nixpkgs.nixlore.dev>
In-Reply-To: <481421.patch.6d3f640b11fe@nixpkgs.nixlore.dev>
References: <481421@nixpkgs.nixlore.dev> <481421.patch.6d3f640b11fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481421#discussion_r2723227898
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6945,9 +6945,6 @@ with pkgs;
>  
>    #GMP ex-satellite, so better keep it near gmp
>    # A GMP fork

Theese comments should be cleaned up
