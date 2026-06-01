From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich: old pg_dump version used by default
Date: Mon, 01 Jun 2026 20:28:32 +0000
Message-ID: <526809.c4596250625@nixpkgs.nixlore.dev>
In-Reply-To: <526809@nixpkgs.nixlore.dev>
References: <526809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526809#issuecomment-4596250625
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would probably be sufficient to change `pkgs.postgresql` to `pkgs.postgresql_18` here:

Why doesn't `pkgs.postgresql` use the latest version?
