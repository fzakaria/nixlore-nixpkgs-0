From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: init
Date: Tue, 30 Dec 2025 08:24:58 +0000
Message-ID: <475237.rc2652495537@nixpkgs.nixlore.dev>
In-Reply-To: <475237@nixpkgs.nixlore.dev>
References: <475237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475237#discussion_r2652495537
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/redox-os/relibc/default.nix b/pkgs/os-specific/redox-os/relibc/default.nix
> @@ -0,0 +1,56 @@
> +{

The directory should be called relibc not libc to avoid confusion.
