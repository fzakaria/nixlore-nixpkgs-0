From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins: resolve github repository redirects
Date: Fri, 03 Apr 2026 21:26:21 +0000
Message-ID: <506410.patch.02d83af6e39f@nixpkgs.nixlore.dev>
In-Reply-To: <506410@nixpkgs.nixlore.dev>
References: <506410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506410/commits/02d83af6e39fb3403514ab5eb0c0b34368da4ad9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 74841e663c39..f2f6ca228063 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1800,7 +1800,7 @@ https://github.com/ywpkwon/yank-path.nvim/,HEAD,
 https://github.com/gbprod/yanky.nvim/,HEAD,
 https://github.com/HerringtonDarkholme/yats.vim/,,
 https://github.com/mikavilpas/yazi.nvim/,HEAD,
-https://github.com/lucasew/yescapsquit.vim/,HEAD,
+https://github.com/lucasew-graveyard/yescapsquit.vim/,HEAD,
 https://github.com/elkowar/yuck.vim/,HEAD,
 https://github.com/fsharp/zarchive-vim-fsharp/,,
 https://github.com/KabbAmine/zeavim.vim/,,
