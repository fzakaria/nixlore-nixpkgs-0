From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: move to pkgs/by-name
Date: Sun, 17 May 2026 11:08:23 +0000
Message-ID: <521223.c4470383120@nixpkgs.nixlore.dev>
In-Reply-To: <521223@nixpkgs.nixlore.dev>
References: <521223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521223#issuecomment-4470383120
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that, ideally, `mbedtls_4` should use `pkgs/by-name/mb/mbedtls_4/package.nix` rather than `pkgs/by-name/mb/mbedtls/4.nix`?
