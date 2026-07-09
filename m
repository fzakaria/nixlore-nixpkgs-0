From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trae: init at 2.3.17433
Date: Thu, 09 Jul 2026 14:17:41 +0000
Message-ID: <507709.rc3552314825@nixpkgs.nixlore.dev>
In-Reply-To: <507709.patch.1fb19ea8a49f@nixpkgs.nixlore.dev>
References: <507709@nixpkgs.nixlore.dev> <507709.patch.1fb19ea8a49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507709#discussion_r3552314825
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9909,6 +9909,12 @@
> [...]
>      keys = [ { fingerprint = "62BD BF30 83E9 7076 9665 B60B 3AA3 153E 98B0 D771"; } ];
>    };
> +  goblinkingdev = {
> +    email = "goblinking_f@proton.me";
> +    github = "goblinkingdev";
> +    githubId = 68219518;
> +    name = "Jareth Gallardo";
> +    keys = [ { fingerprint = "6AB8 CB49 07CD 2FDB AB6F  F366 9C56 81B7 100E 8E70"; } ];

```suggestion
    keys = [ { fingerprint = "6AB8 CB49 07CD 2FDB AB6F  F366 9C56 81B7 100E 8E70"; } ];
  };
```
