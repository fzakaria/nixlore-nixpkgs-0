From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: 1.2.6 -> 1.3.0
Date: Mon, 20 Apr 2026 06:23:28 +0000
Message-ID: <510271.rc3108646287@nixpkgs.nixlore.dev>
In-Reply-To: <510271.patch.183ac51d1f7d@nixpkgs.nixlore.dev>
References: <510271@nixpkgs.nixlore.dev> <510271.patch.183ac51d1f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510271#discussion_r3108646287
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -6,19 +6,21 @@
> [...]
> -  version = "1.2.6";
> +  version = "1.3.0";
>    src = fetchFromGitHub {
>      owner = "inventree";
>      repo = "inventree";
>      tag = "${version}";
> -    hash = "sha256-JJtjW0PAsGiDnM8vwqrSdDtO6QuzdVoyY4MeEyaSH4w=";
> +    hash = "sha256-JoU0aNniSs8qtxfjepbQ9ST3DyQamBxKJkrx8XeTs7Y=";

```suggestion
    hash = "sha256-U7HKHwKDNltaRPlISb6jGj1Pw2WsEa6lmhHwbX6eyqM=";
```
