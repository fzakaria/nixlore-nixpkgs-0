From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docuseal: remove in-tree yarn.lock
Date: Sat, 08 Nov 2025 22:47:32 +0000
Message-ID: <459892.patch.bd9cca6797f9@nixpkgs.nixlore.dev>
In-Reply-To: <459892@nixpkgs.nixlore.dev>
References: <459892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459892/commits/bd9cca6797f9815c11598d1dc0d110acd69aa648
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docuseal/package.nix |   18 +-
 pkgs/by-name/do/docuseal/update.sh   |    9 +-
 pkgs/by-name/do/docuseal/yarn.lock   | 6605 --------------------------
 3 files changed, 8 insertions(+), 6624 deletions(-)
 delete mode 100644 pkgs/by-name/do/docuseal/yarn.lock

[nixlore: this patch is 323677 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/do/docuseal/package.nix b/pkgs/by-name/do/docuseal/package.nix
diff --git a/pkgs/by-name/do/docuseal/update.sh b/pkgs/by-name/do/docuseal/update.sh
diff --git a/pkgs/by-name/do/docuseal/yarn.lock b/pkgs/by-name/do/docuseal/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/bd9cca6797f9815c11598d1dc0d110acd69aa648.patch
