From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.1.77 -> 0.1.86
Date: Wed, 21 Jan 2026 22:27:49 +0000
Message-ID: <482054.rc2714576672@nixpkgs.nixlore.dev>
In-Reply-To: <482054.patch.4d6a0197d6e0@nixpkgs.nixlore.dev>
References: <482054@nixpkgs.nixlore.dev> <482054.patch.4d6a0197d6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482054#discussion_r2714576672
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -8,21 +8,21 @@
>    gitMinimal,
>    deno,
>    nix-update-script,
> +  versionCheckHook,
> +  clang,

```suggestion
```
