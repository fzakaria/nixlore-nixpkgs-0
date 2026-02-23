From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecosmic: init at 0.1-unstable-2026-01-21
Date: Mon, 23 Feb 2026 15:22:54 +0000
Message-ID: <493054.rc2841459894@nixpkgs.nixlore.dev>
In-Reply-To: <493054.patch.cf5a0ed45c32@nixpkgs.nixlore.dev>
References: <493054@nixpkgs.nixlore.dev> <493054.patch.cf5a0ed45c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493054#discussion_r2841459894
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutecosmic/package.nix b/pkgs/by-name/cu/cutecosmic/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/IgKh/cutecosmic";
> +    description = "Qt platform theme for COSMIC Desktop environment";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      amozeo

Do you mind adding me too? I'm `lib.maintainers.thefossguy`.
