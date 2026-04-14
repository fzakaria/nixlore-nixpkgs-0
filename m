From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-18 -> 7.1.2-19
Date: Tue, 14 Apr 2026 18:50:43 +0000
Message-ID: <509960.c4246351345@nixpkgs.nixlore.dev>
In-Reply-To: <509960@nixpkgs.nixlore.dev>
References: <509960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509960#issuecomment-4246351345
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509960 -p imagemagick -p imagemagick.passthru.tests`
Commit: [`6089739e94edade5b533754902b006318e05c4ec`](https://github.com/NixOS/nixpkgs/commit/6089739e94edade5b533754902b006318e05c4ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6089739e94edade5b533754902b006318e05c4ec..pull/509960/head))
Merge: [`4e704c6fcfd7bff66d6614020c0c647c633a887e`](https://github.com/NixOS/nixpkgs/commit/4e704c6fcfd7bff66d6614020c0c647c633a887e)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24403505652

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- imagemagick
- imagemagick.dev (imagemagick.dev.dev, imagemagick.dev.doc)
- imagemagick.doc (imagemagick.doc.dev, imagemagick.doc.doc)
- imagemagick.passthru.tests.ImageMagick
- imagemagick.passthru.tests.ImageMagick.devdoc (imagemagick.passthru.tests.ImageMagick.devdoc.devdoc)
- imagemagick.passthru.tests.img2pdf
- imagemagick.passthru.tests.img2pdf.dist (imagemagick.passthru.tests.img2pdf.dist.dist)
- imagemagick.passthru.tests.nixos-icons
- imagemagick.passthru.tests.pkg-config
- imagemagick.passthru.tests.willow
- imagemagick.passthru.tests.willow.dist (imagemagick.passthru.tests.willow.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- imagemagick
- imagemagick.dev (imagemagick.dev.dev, imagemagick.dev.doc)
- imagemagick.doc (imagemagick.doc.dev, imagemagick.doc.doc)
- imagemagick.passthru.tests.ImageMagick
- imagemagick.passthru.tests.ImageMagick.devdoc (imagemagick.passthru.tests.ImageMagick.devdoc.devdoc)
- imagemagick.passthru.tests.img2pdf
- imagemagick.passthru.tests.img2pdf.dist (imagemagick.passthru.tests.img2pdf.dist.dist)
- imagemagick.passthru.tests.nixos-icons
- imagemagick.passthru.tests.pkg-config
- imagemagick.passthru.tests.willow
- imagemagick.passthru.tests.willow.dist (imagemagick.passthru.tests.willow.dist.dist)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- imagemagick.passthru.tests.img2pdf
- imagemagick.passthru.tests.img2pdf.dist (imagemagick.passthru.tests.img2pdf.dist.dist)
- imagemagick.passthru.tests.willow
- imagemagick.passthru.tests.willow.dist (imagemagick.passthru.tests.willow.dist.dist)

  :white_check_mark: 7 packages built:

- imagemagick
- imagemagick.dev (imagemagick.dev.dev, imagemagick.dev.doc)
- imagemagick.doc (imagemagick.doc.dev, imagemagick.doc.doc)
- imagemagick.passthru.tests.ImageMagick
- imagemagick.passthru.tests.ImageMagick.devdoc (imagemagick.passthru.tests.ImageMagick.devdoc.devdoc)
- imagemagick.passthru.tests.nixos-icons
- imagemagick.passthru.tests.pkg-config

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- imagemagick.passthru.tests.img2pdf
- imagemagick.passthru.tests.img2pdf.dist (imagemagick.passthru.tests.img2pdf.dist.dist)
- imagemagick.passthru.tests.willow
- imagemagick.passthru.tests.willow.dist (imagemagick.passthru.tests.willow.dist.dist)

  :white_check_mark: 7 packages built:

- imagemagick
- imagemagick.dev (imagemagick.dev.dev, imagemagick.dev.doc)
- imagemagick.doc (imagemagick.doc.dev, imagemagick.doc.doc)
- imagemagick.passthru.tests.ImageMagick
- imagemagick.passthru.tests.ImageMagick.devdoc (imagemagick.passthru.tests.ImageMagick.devdoc.devdoc)
- imagemagick.passthru.tests.nixos-icons
- imagemagick.passthru.tests.pkg-config
