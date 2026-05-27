From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustang-cli: init at 2.23.1
Date: Wed, 27 May 2026 23:00:06 +0000
Message-ID: <518374.rc3314307665@nixpkgs.nixlore.dev>
In-Reply-To: <518374.patch.ec29e2cd792f@nixpkgs.nixlore.dev>
References: <518374@nixpkgs.nixlore.dev> <518374.patch.ec29e2cd792f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518374#discussion_r3314307665
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  meta = {
> +    mainProgram = "mustang-cli";
> +    description = "Open Source Java e-Invoicing library, validator and tool (Factur-X/ZUGFeRD, UNCEFACT/CII XRechnung)";
> +    homepage = "https://www.mustangproject.org";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ angelodlfrtr ];
> +  };
> +}

```suggestion
})
```
