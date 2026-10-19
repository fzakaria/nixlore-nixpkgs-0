From: "Indra55" <Indra55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bezel: init at 1.0.0
Date: Mon, 19 Oct 2026 03:52:49 +0000
Message-ID: <572577.rc4310175720@nixpkgs.nixlore.dev>
In-Reply-To: <572577.rc4306905527@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev> <572577.rc4306905527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577#discussion_r4310175720
X-GitHub-Login: Indra55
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

The ID is correct. GitHub’s numeric user lookup uses /user/{id} rather than /users/{id}. This endpoint returns my account, Indra55.
