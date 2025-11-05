From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild-ng: also consider `--no-build-output` with flake rebuilds
Date: Wed, 05 Nov 2025 20:34:30 +0000
Message-ID: <458863.c3493273441@nixpkgs.nixlore.dev>
In-Reply-To: <458863@nixpkgs.nixlore.dev>
References: <458863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458863#issuecomment-3493273441
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada -- I'm seeing the NixOS tests (`nixos-rebuild-ng.tests`) hang forever instead of completing. Are these in a bad state?

Very likely, I need to eventually take a look at those tests again, but they're a pain to debug sadly.
