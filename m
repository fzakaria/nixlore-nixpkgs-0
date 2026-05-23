From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chronicler: init at 0.47.0
Date: Sat, 23 May 2026 12:44:41 +0000
Message-ID: <495625.rc3292786906@nixpkgs.nixlore.dev>
In-Reply-To: <495625.patch.0d802969707f@nixpkgs.nixlore.dev>
References: <495625@nixpkgs.nixlore.dev> <495625.patch.0d802969707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495625#discussion_r3292786906
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1250,6 +1250,13 @@ lib.mapAttrs mkLicense (
>        free = false;
>      };
>  
> +    polyFormShield = {
> +      fullName = "PolyForm Shield License 1.0.0";
> +      url = "https://polyformproject.org/wp-content/uploads/2020/06/PolyForm-Shield-1.0.0.txt";

404
