From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter: 0.10.0-unstable-2025-05-24 -> 0.10.0-unstable-2025-12-29
Date: Mon, 15 Dec 2025 00:39:59 +0000
Message-ID: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
In-Reply-To: <470883@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883/commits/71f1b82b973b6eb347fe9332099ab3cf14cd6e79
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md          |    2 +
 pkgs/applications/editors/neovim/utils.nix    |  126 +-
 .../editors/vim/plugins/generated.nix         |    6 +-
 .../nvim-treesitter-parsers/default.nix       |    2 +-
 .../vim/plugins/nvim-treesitter/generated.nix | 8189 +++++++++--------
 .../vim/plugins/nvim-treesitter/overrides.nix |  132 +-
 .../plugins/utils/nvim-treesitter/update.py   |   64 +-
 7 files changed, 4764 insertions(+), 3757 deletions(-)

[nixlore: this patch is 308372 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-parsers/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-parsers/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/71f1b82b973b6eb347fe9332099ab3cf14cd6e79.patch
