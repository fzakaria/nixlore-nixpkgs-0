From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.18 -> 1.12.21
Date: Wed, 10 Jun 2026 10:35:31 +0000
Message-ID: <524899.rc3387533991@nixpkgs.nixlore.dev>
In-Reply-To: <524899.patch.b0dd09c4c995@nixpkgs.nixlore.dev>
References: <524899@nixpkgs.nixlore.dev> <524899.patch.b0dd09c4c995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524899#discussion_r3387533991
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
> @@ -6,14 +6,12 @@
>    nodejs,
>    jitsi-meet,
>    fetchPnpmDeps,
> -  pnpm_10,
> +  pnpm,

Ditto.
