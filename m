From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.synchronizer: init at 0.1
Date: Tue, 07 Oct 2025 13:08:25 +0000
Message-ID: <448246.rc2410579000@nixpkgs.nixlore.dev>
In-Reply-To: <448246.patch.2236baec5051@nixpkgs.nixlore.dev>
References: <448246@nixpkgs.nixlore.dev> <448246.patch.2236baec5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448246#discussion_r2410579000
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -21630,6 +21630,11 @@
>      githubId = 77415970;
>      name = "Redhawk";
>    };
> +  redianthus = {

`email` and `name` are missing.

The name is important because since people are going to trust your code, we should at least know who you are.

`redianthus` I did try to contact you over e-mail but since it wasn't available it wasn't possible.

You have requested to join OCaml team at GitHub, unfortunately I have lost my authorization access (can't generate security tokens) to GitHub. So I'm unable to grant you access until I'm able to recover my credential. Also, if you want to join the OCaml team, I think, you should consider adding yourself to the OCaml team [here](https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix#L987).
