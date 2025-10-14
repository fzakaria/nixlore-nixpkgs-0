From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lctime: init at 0.0.26
Date: Tue, 14 Oct 2025 09:20:58 +0000
Message-ID: <437210.rc2428486555@nixpkgs.nixlore.dev>
In-Reply-To: <437210.patch.0b70b3502910@nixpkgs.nixlore.dev>
References: <437210@nixpkgs.nixlore.dev> <437210.patch.0b70b3502910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437210#discussion_r2428486555
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liberty-parser/default.nix b/pkgs/development/python-modules/liberty-parser/default.nix
> @@ -0,0 +1,65 @@
> +{

I suggest to apply some sort of ordering of function parameters (logical/alphabetical)
