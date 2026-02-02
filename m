From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ufo-extractor: init at 0.8.1
Date: Mon, 02 Feb 2026 09:36:50 +0000
Message-ID: <482691.rc2753413998@nixpkgs.nixlore.dev>
In-Reply-To: <482691.patch.ea904951aab5@nixpkgs.nixlore.dev>
References: <482691@nixpkgs.nixlore.dev> <482691.patch.ea904951aab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482691#discussion_r2753413998
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufo-extractor/default.nix b/pkgs/development/python-modules/ufo-extractor/default.nix

```suggestion
    homepage = "https://github.com/robotools/extractor";
    changelog = "https://github.com/robotools/extractor/releases/tag/${finalAttrs.src.tag}";
```
