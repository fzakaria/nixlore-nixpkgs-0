From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yrba: init at 2.4.0
Date: Fri, 08 May 2026 18:16:43 +0000
Message-ID: <518130.rc3210547625@nixpkgs.nixlore.dev>
In-Reply-To: <518130.patch.a68970f7f4dd@nixpkgs.nixlore.dev>
References: <518130@nixpkgs.nixlore.dev> <518130.patch.a68970f7f4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518130#discussion_r3210547625
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yr/yrba/package.nix b/pkgs/by-name/yr/yrba/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "Incremental remote backups made easy!";
> +    homepage = "https://github.com/lilith-roth/yrba";
> +    changelog = "https://github.com/lilith-roth/yrba/releases/tag/v${version}";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ lilith-roth ];
> +    mainProgram = "yrba";
> +  };
> +}

```suggestion
})
```
