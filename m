From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nemo-relay: init at 0.7.3
Date: Sun, 16 Aug 2026 13:37:03 +0000
Message-ID: <553322.rc3791868928@nixpkgs.nixlore.dev>
In-Reply-To: <553322.rc3791868590@nixpkgs.nixlore.dev>
References: <553322@nixpkgs.nixlore.dev> <553322.rc3791868590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553322#discussion_r3791868928
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  langgraph-checkpoint,
> +  langsmith,
> +  opentelemetry-proto,
> +  pydantic,
> +  pytest-asyncio,
> +  pytestCheckHook,
> +  rustPlatform,
> +  typing-extensions,

(nit, if you don't mind ofc)
