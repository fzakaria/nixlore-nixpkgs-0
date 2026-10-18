From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bezel: init at 1.0.0
Date: Sun, 18 Oct 2026 11:51:22 +0000
Message-ID: <572577.rc4306905527@nixpkgs.nixlore.dev>
In-Reply-To: <572577.patch.e02bfe26a778@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev> <572577.patch.e02bfe26a778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577#discussion_r4306905527
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12389,6 +12389,11 @@
>      matrix = "@indium114:matrix.org";
>      keys = [ { fingerprint = "FEC7 A1E4 0F1A 528B 865C  A0B8 6249 5C16 5883 2CF0"; } ];
>    };
> +  Indra55 = {
> +    name = "Hitanshu";
> +    github = "Indra55";
> +    githubId = 121685112;

https://api.github.com/users/121685112 has a 404 error, so I think this is incorrect.
