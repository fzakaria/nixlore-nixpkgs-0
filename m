From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-keeper: 0.30.1 -> 0.33.0
Date: Wed, 15 Apr 2026 21:42:50 +0000
Message-ID: <509219.rc3089540625@nixpkgs.nixlore.dev>
In-Reply-To: <509219.rc3089525010@nixpkgs.nixlore.dev>
References: <509219@nixpkgs.nixlore.dev> <509219.rc3089525010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509219#discussion_r3089540625
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/task-keeper/package.nix b/pkgs/by-name/ta/task-keeper/package.nix
> @@ -2,34 +2,82 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "linux-china";
>      repo = "task-keeper";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-/ZmwCvoYdX733c5QkUE0KuUdHeibJkXD5wNHR7Cr7aU=";
> +    hash = "sha256-pSMF0ORwHUV9H6RAMRaEt/A61MVIj5cQcsY+wDDyAwk=";
> +  };

Since i was in the process of merging this, i'll go ahead and push such a comment :+1:
