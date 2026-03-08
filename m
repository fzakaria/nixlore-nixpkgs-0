From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: 0.26.0 -> 0.27.0
Date: Sun, 08 Mar 2026 17:13:59 +0000
Message-ID: <495393.rc2902139539@nixpkgs.nixlore.dev>
In-Reply-To: <495393.patch.1821e3d97468@nixpkgs.nixlore.dev>
References: <495393@nixpkgs.nixlore.dev> <495393.patch.1821e3d97468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495393#discussion_r2902139539
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
> @@ -3,71 +3,48 @@
> [...]
> -  eyed3,
>    flac,
> -  imagemagick,
> -  intermodal,
>    lame,
>    makeBinaryWrapper,
>    sox,
>    writableTmpDirAsHomeHook,

Can be removed as well?
