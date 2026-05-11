From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vibe-kanban: init at 0.0.155
Date: Mon, 11 May 2026 05:25:28 +0000
Message-ID: <481048.rc3216518641@nixpkgs.nixlore.dev>
In-Reply-To: <481048.patch.82d5bd975ed1@nixpkgs.nixlore.dev>
References: <481048@nixpkgs.nixlore.dev> <481048.patch.82d5bd975ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481048#discussion_r3216518641
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vibe-kanban/package.nix b/pkgs/by-name/vi/vibe-kanban/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    description = "Get 10X more out of Claude Code, Gemini CLI, Codex, Amp and other coding agents";
> +    homepage = "https://vibekanban.com";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ conao3 ];
> +    mainProgram = "vibe-kanban";
> +    platforms = lib.platforms.unix;
> +  };
> +}

```suggestion
})
```
