From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] home-assistant: 2026.11.2 -> 2026.11.3
Date: Mon, 23 Nov 2026 23:55:01 +0000
Message-ID: <592317.rc4673636434@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317#discussion_r4673636434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
> @@ -8,13 +8,13 @@
>  buildHomeAssistantComponent rec {
>    owner = "bastgau";
>    domain = "pi_hole_v6";
> -  version = "1.22.1";
> +  version = "1.24.0b4";

same here
