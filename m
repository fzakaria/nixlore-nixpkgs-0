From: "snoweuph" <snoweuph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: astro-language-server: Error: Cannot find module 'typescript'
Date: Wed, 10 Jun 2026 19:57:57 +0000
Message-ID: <528614.c4673930691@nixpkgs.nixlore.dev>
In-Reply-To: <528614@nixpkgs.nixlore.dev>
References: <528614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528614#issuecomment-4673930691
X-GitHub-Login: snoweuph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated to latest nixpkgs unstable.

Still can reproduce with the steps above.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260606.a799d3e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/wz6pw7bm0qmj0j6n8i2craddlhj662l5-source`
