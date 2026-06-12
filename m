From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autodoc-pydantic: init at 2.2.0
Date: Fri, 12 Jun 2026 11:47:11 +0000
Message-ID: <457805.r4485312513@nixpkgs.nixlore.dev>
In-Reply-To: <457805@nixpkgs.nixlore.dev>
References: <457805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457805#pullrequestreview-4485312513
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like this project is broken with newer versions of sphinx
https://github.com/mansenfranzen/autodoc_pydantic/issues/343

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package python314Packages.autodoc-pydantic --package python313Packages.autodoc-pydantic`
Commit: `d5a93335fb06645e9c572a0ea25757b83ded677e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.autodoc-pydantic
- python314Packages.autodoc-pydantic

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.autodoc-pydantic
- python314Packages.autodoc-pydantic

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python313Packages.autodoc-pydantic
- python314Packages.autodoc-pydantic

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.autodoc-pydantic
- python314Packages.autodoc-pydantic
