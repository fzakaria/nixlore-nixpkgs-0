From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Mon, 11 May 2026 09:49:07 +0000
Message-ID: <505103.rc3217834305@nixpkgs.nixlore.dev>
In-Reply-To: <505103.patch.7d318dfe3b95@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev> <505103.patch.7d318dfe3b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#discussion_r3217834305
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -305,19 +305,26 @@ This package puts the corepack wrappers for pnpm and yarn in your PATH, and they
>  
>  ### pnpm {#javascript-pnpm}
>  
> -pnpm is available as the top-level package `pnpm`. Additionally, there are variants pinned to certain major versions, like `pnpm_8`, `pnpm_9` and `pnpm_10`, which support different sets of lock file versions.
> +pnpm is available as the top-level package `pnpm`. Additionally, there are variants pinned to certain major versions, like `pnpm_8`, `pnpm_9`, `pnpm_10` `pnpm_10_29_2` and `pnpm_11`, which support different sets of lock file versions.

Nit: missing comma before `pnpm_10_29_2`
