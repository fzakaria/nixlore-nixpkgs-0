From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.native-sparse-attention-pytorch: init at 0.2.3
Date: Mon, 14 Sep 2026 10:04:52 +0000
Message-ID: <559690.rc4004097233@nixpkgs.nixlore.dev>
In-Reply-To: <559690.patch.db4f4a243746@nixpkgs.nixlore.dev>
References: <559690@nixpkgs.nixlore.dev> <559690.patch.db4f4a243746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559690#discussion_r4004097233
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix b/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  rotary-embedding-torch,
> +  torch,
> +  tqdm,
> +  pytestCheckHook,
> +  nix-update-script,
> +
> +  # passthru
> +  native-sparse-attention-pytorch,

```suggestion
```
