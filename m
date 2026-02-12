From: "ulucs" <ulucs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdl: init 0.1.5+1.12.1
Date: Thu, 12 Feb 2026 13:16:12 +0000
Message-ID: <488829.rc2798845473@nixpkgs.nixlore.dev>
In-Reply-To: <488829.patch.88da5fc10f60@nixpkgs.nixlore.dev>
References: <488829@nixpkgs.nixlore.dev> <488829.patch.88da5fc10f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488829#discussion_r2798845473
X-GitHub-Login: ulucs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdl/package.nix b/pkgs/by-name/av/avdl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "Rust port of avro-tools' IDL tooling";
> +    homepage = "https://github.com/jonhoo/avdl";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ck3d ];
> +    mainProgram = "avdl";
> +  };
> +}

```suggestion
})
```
