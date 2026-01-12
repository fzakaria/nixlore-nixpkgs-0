From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: 2025.20250703 -> 2025.20260202
Date: Mon, 12 Jan 2026 14:07:19 +0000
Message-ID: <479358.patch.5851fddc7f0b@nixpkgs.nixlore.dev>
In-Reply-To: <479358@nixpkgs.nixlore.dev>
References: <479358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479358/commits/5851fddc7f0be9e535f405ec0462644f2ef8c081
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/texlive/default.nix                 |    4 +
 pkgs/tools/typesetting/tex/texlive/bin.nix    |   24 +-
 .../tools/typesetting/tex/texlive/default.nix |   19 +-
 .../typesetting/tex/texlive/fixed-hashes.nix  | 4230 +++++----
 .../tex/texlive/generate-fixed-hashes.nix     |   13 +-
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed |    3 +
 .../tex/texlive/tlpdb-overrides.nix           |   13 +-
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 8109 ++++++++++-------
 8 files changed, 6943 insertions(+), 5472 deletions(-)

[nixlore: this patch is 1530933 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5851fddc7f0be9e535f405ec0462644f2ef8c081.patch
