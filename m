From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pytango,zapf,quango,pluto}: init
Date: Mon, 03 Aug 2026 11:17:45 +0000
Message-ID: <547650.rc3703414572@nixpkgs.nixlore.dev>
In-Reply-To: <547650.patch.13f231cc89e2@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev> <547650.patch.13f231cc89e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650#discussion_r3703414572
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -28636,6 +28600,13 @@
> [...]
>      name = "Timothy Stott";
>    };
> +  tincotema = {
> +    email = "tincotema@tincotema.org";
> +    github = "tincotema";
> +    githubId = 41209208;
> +    name = "tincotema";
> +    keys = [ { fingerprint = " F9D5 F663 E497 5CB1 66B5  FEA2 A961 39D7 C110 556C"; } ];

```suggestion
    keys = [ { fingerprint = "F9D5 F663 E497 5CB1 66B5  FEA2 A961 39D7 C110 556C"; } ];
```
