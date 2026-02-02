From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lpips: init at 0.1.4
Date: Mon, 02 Feb 2026 10:54:22 +0000
Message-ID: <482810.rc2753743833@nixpkgs.nixlore.dev>
In-Reply-To: <482810.patch.d05b736694cb@nixpkgs.nixlore.dev>
References: <482810@nixpkgs.nixlore.dev> <482810.patch.d05b736694cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482810#discussion_r2753743833
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lpips/default.nix b/pkgs/development/python-modules/lpips/default.nix

```suggestion

  build-system = [
    setuptools
  ];

```
