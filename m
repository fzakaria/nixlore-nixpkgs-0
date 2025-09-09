From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talosctl: 1.10.7 -> 1.11.0
Date: Tue, 09 Sep 2025 11:47:12 +0000
Message-ID: <440870.rc2333224692@nixpkgs.nixlore.dev>
In-Reply-To: <440870.patch.096fd16d57be@nixpkgs.nixlore.dev>
References: <440870@nixpkgs.nixlore.dev> <440870.patch.096fd16d57be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440870#discussion_r2333224692
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talosctl/package.nix b/pkgs/by-name/ta/talosctl/package.nix
> @@ -8,16 +8,16 @@
> [...]
>      repo = "talos";
>      tag = "v${version}";
> -    hash = "sha256-ve10wLoPVvZQKyzJVxtTTPCwDg9s+2Z06g2fwzm46mk=";
> +    hash = "sha256-MORn1HUerHHI3o0lmXamx5D7JI8y5z7MDn7z5+QmNhs=";
>    };
>  
> -  vendorHash = "sha256-Ib99XI9jAVNTOChjRuiF1L194XjQILMDQjv7ugGYQA0=";
> +  vendorHash = "sha256-6UVhWh53pHo6xZOXw/uncDL1AvnsFG27G4FX/qPfedU=";

```suggestion
  vendorHash = "sha256-x9In+TaEuYMB0swuMzyXQRRnWgP1Krg7vKQH4lqDf+c=";
```
