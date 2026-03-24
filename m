From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.translatehtml: 1.5.2 -> 1.5.3; modernize; disable aarch64 tests
Date: Tue, 24 Mar 2026 22:48:38 +0000
Message-ID: <503110.c4121922184@nixpkgs.nixlore.dev>
In-Reply-To: <503110@nixpkgs.nixlore.dev>
References: <503110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503110#issuecomment-4121922184
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `x86_64-linux`

  :white_check_mark: 6 packages built:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
