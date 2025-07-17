From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Thu, 17 Jul 2025 20:09:08 +0000
Message-ID: <425607.rc2214197884@nixpkgs.nixlore.dev>
In-Reply-To: <425607.rc2213772874@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.rc2213772874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2214197884
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  sourceRoot = "Kiro";
> +  patchVSCodePath = true;
> +
> +  tests = { };
> +  updateScript = null;
> +
> +  meta = {
> +    description = "The AI IDE for prototype to production built on VSCode";

IDE for Agentic AI workflows based on VS Code
