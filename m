From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.foundrytools: init at 0.1.5
Date: Mon, 30 Mar 2026 22:02:46 +0000
Message-ID: <483275.rc3012412625@nixpkgs.nixlore.dev>
In-Reply-To: <483275.patch.20b6d30d2c40@nixpkgs.nixlore.dev>
References: <483275@nixpkgs.nixlore.dev> <483275.patch.20b6d30d2c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483275#discussion_r3012412625
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foundrytools/default.nix b/pkgs/development/python-modules/foundrytools/default.nix

```suggestion
    hash = "sha256-dmMu9FTr754ax6dSfz1cn/CgmMVbEECQgyZaW+66UrU=";
```
No need to keep the next hash around.
