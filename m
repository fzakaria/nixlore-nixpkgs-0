From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: update, pin rails
Date: Wed, 17 Sep 2025 10:03:56 +0000
Message-ID: <443679.rc2354988207@nixpkgs.nixlore.dev>
In-Reply-To: <443679.rc2354960725@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev> <443679.rc2354960725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679#discussion_r2354988207
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
> @@ -2200,17 +2433,6 @@
>      };
>      version = "3.1.2";
>    };
> -  kdl = {

pinning camping brought this back
