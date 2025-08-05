From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins: resolve github repository redirects
Date: Tue, 05 Aug 2025 13:28:54 +0000
Message-ID: <431162.patch.9e4d4a42aec1@nixpkgs.nixlore.dev>
In-Reply-To: <431162@nixpkgs.nixlore.dev>
References: <431162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431162/commits/9e4d4a42aec1910513c23c4188384f2888b96384
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 4562f5a2dc3f..c5cba23c71fe 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -347,7 +347,7 @@ https://github.com/Bekaboo/dropbar.nvim/,HEAD,
 https://github.com/earthly/earthly.vim/,HEAD,
 https://github.com/GustavEikaas/easy-dotnet.nvim/,HEAD,
 https://github.com/Shougo/echodoc.vim/,,
-https://github.com/ssstba/ecolog.nvim/,HEAD,
+https://github.com/ph1losof/ecolog.nvim/,HEAD,
 https://github.com/sainnhe/edge/,,
 https://github.com/geldata/edgedb-vim/,,
 https://github.com/folke/edgy.nvim/,HEAD,
