From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiratui: init at 1.1.0
Date: Thu, 11 Sep 2025 12:54:32 +0000
Message-ID: <442025.rc2340719443@nixpkgs.nixlore.dev>
In-Reply-To: <442025.patch.5c877f727e1e@nixpkgs.nixlore.dev>
References: <442025@nixpkgs.nixlore.dev> <442025.patch.5c877f727e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442025#discussion_r2340719443
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jiratui/package.nix b/pkgs/by-name/ji/jiratui/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "click"
> +  ];
> +
> +  meta = {
> +    description = "A Textual User Interface for interacting with Atlassian Jira from your shell";
> +    homepage = "https://github.com/whyisdifficult/jiratui";
> +    license = lib.licenses.mit;
> +  };

need maintainer
