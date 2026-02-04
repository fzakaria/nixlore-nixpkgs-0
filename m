From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins: resolve github repository redirects
Date: Wed, 04 Feb 2026 17:41:36 +0000
Message-ID: <486991.patch.c9fc1ac576ba@nixpkgs.nixlore.dev>
In-Reply-To: <486991@nixpkgs.nixlore.dev>
References: <486991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486991/commits/c9fc1ac576babc4756208b739d473dc2374ef0ae
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 5dda13d0cbe2..8df1014f41c5 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -20,7 +20,7 @@ https://github.com/goropikari/LibDeflate.nvim/,HEAD,
 https://github.com/molleweide/LuaSnip-snippets.nvim/,HEAD,
 https://github.com/Valloric/MatchTagAlways/,,
 https://github.com/numToStr/Navigator.nvim/,,
-https://github.com/Lanxox/NeoSolarized/,,
+https://github.com/lanx-x/NeoSolarized/,,
 https://github.com/GCBallesteros/NotebookNavigator.nvim/,HEAD,
 https://github.com/chrisbra/NrrwRgn/,,
 https://github.com/Eutrius/Otree.nvim/,HEAD,
@@ -919,7 +919,7 @@ https://github.com/s1n7ax/nvim-search-and-replace/,HEAD,
 https://github.com/garymjr/nvim-snippets/,,
 https://github.com/dcampos/nvim-snippy/,HEAD,
 https://github.com/ishan9299/nvim-solarized-lua/,,
-https://github.com/lucidph3nx/nvim-sops/,HEAD,
+https://github.com/prismatic-koi/nvim-sops/,HEAD,
 https://github.com/chrisgrieser/nvim-spider/,HEAD,
 https://github.com/kylechui/nvim-surround/,main,
 https://github.com/svermeulen/nvim-teal-maker/,HEAD,
