From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.impatience: add hideyosh1 to maintainers
Date: Wed, 29 Jul 2026 18:49:11 +0000
Message-ID: <539465.rc3677194796@nixpkgs.nixlore.dev>
In-Reply-To: <539465.patch.d4405d55defa@nixpkgs.nixlore.dev>
References: <539465@nixpkgs.nixlore.dev> <539465.patch.d4405d55defa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539465#discussion_r3677194796
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11179,6 +11179,13 @@
>      github = "hibiday";
>      githubId = 137286929;
>    };
> +  hideyosh1 = {
> +    email = "penelope.zhong@proton.me";
> +    keys = [ { fingerprint = "01E9 0D3E 815F 84CA 1003  E7D7 2F75 2D18 C2C1 7AF8"; } ];

What key server can I fetch your public key from?

[`maintainers/README.md`](https://github.com/NixOS/nixpkgs/blob/00d4d9bc4d406965d1e0081300dd8c854fd4ba11/maintainers/README.md#individual-maintainer-list) requires me to verify that the maintainers commit was signed with that key.

Also, please update the PR title.
