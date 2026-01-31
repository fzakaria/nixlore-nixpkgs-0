From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] collabora-desktop: init at 25.04.9.2-2
Date: Sat, 31 Jan 2026 06:01:43 +0000
Message-ID: <485564.patch.474b7b36c875@nixpkgs.nixlore.dev>
In-Reply-To: <485564@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564/commits/474b7b36c875aefd19fb0b859bbf24cdab297860
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fedi Jamoussi <Fedi.Jamoussi@protonmail.ch>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 doc/release-notes/rl-2605.section.md          |     2 +
 .../0001-template-copy-permissions-fix.patch  |    31 +
 .../co/collabora-desktop/package-lock.json    | 10873 ++++++++++++++++
 pkgs/by-name/co/collabora-desktop/package.nix |   149 +
 pkgs/by-name/co/collabora-desktop/update.sh   |    39 +
 5 files changed, 11094 insertions(+)
 create mode 100644 pkgs/by-name/co/collabora-desktop/0001-template-copy-permissions-fix.patch
 create mode 100644 pkgs/by-name/co/collabora-desktop/package-lock.json
 create mode 100644 pkgs/by-name/co/collabora-desktop/package.nix
 create mode 100755 pkgs/by-name/co/collabora-desktop/update.sh

[nixlore: this patch is 416854 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
diff --git a/pkgs/by-name/co/collabora-desktop/0001-template-copy-permissions-fix.patch b/pkgs/by-name/co/collabora-desktop/0001-template-copy-permissions-fix.patch
diff --git a/pkgs/by-name/co/collabora-desktop/package-lock.json b/pkgs/by-name/co/collabora-desktop/package-lock.json
diff --git a/pkgs/by-name/co/collabora-desktop/package.nix b/pkgs/by-name/co/collabora-desktop/package.nix
diff --git a/pkgs/by-name/co/collabora-desktop/update.sh b/pkgs/by-name/co/collabora-desktop/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/474b7b36c875aefd19fb0b859bbf24cdab297860.patch
