From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.frigidaire: 0.1.43 -> 1.0.0b2
Date: Sun, 11 Oct 2026 22:51:16 +0000
Message-ID: <563280.rc4243586636@nixpkgs.nixlore.dev>
In-Reply-To: <563280.patch.2469bcd2e5e0@nixpkgs.nixlore.dev>
References: <563280@nixpkgs.nixlore.dev> <563280.patch.2469bcd2e5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563280#discussion_r4243586636
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
> @@ -7,13 +7,13 @@
>  buildHomeAssistantComponent rec {
>    owner = "bm1549";
>    domain = "frigidaire";
> -  version = "0.1.43";
> +  version = "1.0.0b2";

```suggestion
  version = "0.1.53";
```
More recent version exists
