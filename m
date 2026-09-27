From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sun, 27 Sep 2026 14:29:49 +0000
Message-ID: <547171.rc4115706914@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4115706914
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/.gitignore b/pkgs/by-name/ni/nixos-secrets/.gitignore
> @@ -0,0 +1 @@
> +__pycache__

This is already in the global `.gitignore`

https://github.com/NixOS/nixpkgs/blob/568ef1dab44d2e907db23299ca24dd7a09862046/.gitignore#L28
