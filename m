From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos{,/tests}/radicle: adopt; radicle-node: link radicle-ci-broker test
Date: Tue, 24 Mar 2026 10:47:01 +0000
Message-ID: <502983.rc2980642450@nixpkgs.nixlore.dev>
In-Reply-To: <502983.patch.392642c7db3b@nixpkgs.nixlore.dev>
References: <502983@nixpkgs.nixlore.dev> <502983.patch.392642c7db3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502983#discussion_r2980642450
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
> @@ -67,6 +67,7 @@ in
>      maintainers = [
>        julm
>        lorenzleutgeb
> +      defelo
>      ];

```suggestion
    maintainers = [
      defelo
      julm
      lorenzleutgeb
    ];
```
