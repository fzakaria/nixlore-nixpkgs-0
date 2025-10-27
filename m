From: "mipmip" <mipmip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documenso: 0.9 -> 1.12.6
Date: Mon, 27 Oct 2025 14:38:22 +0000
Message-ID: <455280.rc2465941405@nixpkgs.nixlore.dev>
In-Reply-To: <455280.rc2462664205@nixpkgs.nixlore.dev>
References: <455280@nixpkgs.nixlore.dev> <455280.rc2462664205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455280#discussion_r2465941405
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/documenso/apps-remix-package.json b/pkgs/by-name/do/documenso/apps-remix-package.json
> @@ -0,0 +1,105 @@
> [...]
> +    "tsx": "^4.19.2",
> +    "typescript": "5.6.2",
> +    "vite": "^6.3.5",
> +    "vite-plugin-babel-macros": "^1.0.6",
> +    "vite-tsconfig-paths": "^5.1.4"
> +  },
> +  "version": "1.12.6"
> +}

Good point. I was so obsessed getting it build, I forgot to make a clean patch. I now create patches for all updated json-files.
