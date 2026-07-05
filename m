From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.6.4 -> 2026.7.1
Date: Sun, 05 Jul 2026 05:13:29 +0000
Message-ID: <538525.rc3524349438@nixpkgs.nixlore.dev>
In-Reply-To: <538525.patch.4da5c8f6d4b2@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev> <538525.patch.4da5c8f6d4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525#discussion_r3524349438
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/intents.nix b/pkgs/servers/home-assistant/intents.nix
> @@ -19,37 +19,20 @@
> [...]
> -  version = "2026.6.1";
> +  version = "2026.6.24";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "OHF-Voice";
>      repo = "intents-package";
>      # https://github.com/OHF-Voice/intents-package/issues/14

```suggestion
```
