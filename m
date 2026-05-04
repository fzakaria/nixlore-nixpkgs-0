From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet sdk_10_0_2xx: 10.0.202 -> 10.0.203
Date: Mon, 04 May 2026 13:53:22 +0000
Message-ID: <516265.rc3182026173@nixpkgs.nixlore.dev>
In-Reply-To: <516265.patch.70eb2a0b0342@nixpkgs.nixlore.dev>
References: <516265@nixpkgs.nixlore.dev> <516265.patch.70eb2a0b0342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516265#discussion_r3182026173
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/10.0/deps.json b/pkgs/development/compilers/dotnet/10.0/deps.json
> @@ -12,26 +12,26 @@
>      "version": "10.0.5"
>    },
>    {
> -    "hash": "sha256-mo+oXTx0d1MYBu+EoU82S3Sw6hLpGq8MNDVYpSUlwDc=",
>      "pname": "runtime.linux-x64.Microsoft.NETCore.ILAsm",
> +    "sha256": "9a8fa85d3c7477531806ef84a14f364b74b0ea12e91aaf0c343558a52525c037",

I don't understand why these would have changed
