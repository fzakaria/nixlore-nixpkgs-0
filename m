From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slang-server: init at 0.2.10
Date: Sun, 16 Aug 2026 18:40:03 +0000
Message-ID: <551676.rc3792538294@nixpkgs.nixlore.dev>
In-Reply-To: <551676.rc3763987793@nixpkgs.nixlore.dev>
References: <551676@nixpkgs.nixlore.dev> <551676.rc3763987793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551676#discussion_r3792538294
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix

Please use `lib.cmakeBook`/`lib.cmakeFeature` nonetheless.
