From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Mon, 06 Apr 2026 17:09:29 +0000
Message-ID: <490985.rc3040627860@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.d849b27b2de7@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.d849b27b2de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3040627860
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.md b/nixos/modules/services/web-servers/traefik.md
> @@ -0,0 +1,119 @@
> +# Traefik {#module-services-traefik}
> +
> +[Traefik][upstream-1] is an open-source, cloud-native reverse proxy with that

```suggestion
[Traefik][upstream-1] is an open-source, cloud-native reverse proxy that
```
