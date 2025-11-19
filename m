From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:19:52 +0000
Message-ID: <463237.rc2543100758@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2542990324@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2542990324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543100758
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    '';
> +    homepage = "https://projtlauncher.yongdohyun.org.tr/";
> +    changelog = "https://github.com/Project-Tick/ProjT-Launcher/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      minion3665
> +      Scrumplex
> +      getchoo

I'm not the maintainer. I did not make the submission.

Is an LLM answering for you? If so, please refrain from doing that.
