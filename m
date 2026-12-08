From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-cli: 1.0.0 -> 1.0.1
Date: Tue, 08 Dec 2026 16:40:00 +0000
Message-ID: <598517.rc4844191443@nixpkgs.nixlore.dev>
In-Reply-To: <598517.patch.a73f7cc5283d@nixpkgs.nixlore.dev>
References: <598517@nixpkgs.nixlore.dev> <598517.patch.a73f7cc5283d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598517#discussion_r4844191443
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208164000.R2Y17DbFg2KIKzKb5LwHh0_A9rm9qOl2-WuI1t0tGjU@z>

> diff --git a/pkgs/by-name/ho/home-assistant-cli/package.nix b/pkgs/by-name/ho/home-assistant-cli/package.nix
> @@ -30,10 +30,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      jinja2
>      jsonpath-ng
>      netdisco
> +    packaging
>      regex

```suggestion
```
