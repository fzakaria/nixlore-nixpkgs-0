From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Wed, 21 Oct 2026 03:57:49 +0000
Message-ID: <534821.rc4332887885@nixpkgs.nixlore.dev>
In-Reply-To: <534821.patch.adca85a3cf9a@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.patch.adca85a3cf9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r4332887885
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021035749.-sDo6vOLu--mz-uU5GsnrOcqPg3cly36lkComSg5S2o@z>

> diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix

bezel has added some [changes](https://github.com/Indra55/bezel/blob/main/flake.nix) here to `nativeBuildInputs` and `postPatch`, and added a `postInstall` section
