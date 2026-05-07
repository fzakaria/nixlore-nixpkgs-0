From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components.meshcore_ha: init at 2.1.3
Date: Thu, 07 May 2026 16:03:56 +0000
Message-ID: <440915.rc3202895036@nixpkgs.nixlore.dev>
In-Reply-To: <440915.rc2403040889@nixpkgs.nixlore.dev>
References: <440915@nixpkgs.nixlore.dev> <440915.rc2403040889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440915#discussion_r3202895036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/meshcore_ha/package.nix b/pkgs/servers/home-assistant/custom-components/meshcore_ha/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildHomeAssistantComponent,
> +  ruff,

```suggestion
```
