From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: migrate to rfc42-style settings
Date: Wed, 29 Oct 2025 08:46:46 +0000
Message-ID: <448955.rc2472166236@nixpkgs.nixlore.dev>
In-Reply-To: <448955.rc2472008963@nixpkgs.nixlore.dev>
References: <448955@nixpkgs.nixlore.dev> <448955.rc2472008963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448955#discussion_r2472166236
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sssd-legacy-config.nix b/nixos/tests/sssd-legacy-config.nix
> @@ -0,0 +1,37 @@
> +import ./make-test-python.nix (

What do you mean with "renaming this"?
