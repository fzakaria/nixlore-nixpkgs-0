From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins: resolve github repository redirects
Date: Mon, 08 Sep 2025 15:43:48 +0000
Message-ID: <441232.patch.4d371b74ee66@nixpkgs.nixlore.dev>
In-Reply-To: <441232@nixpkgs.nixlore.dev>
References: <441232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441232/commits/4d371b74ee66009da6755a7dafc6be284e17fd4d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 5eb5b50e5b95..c1c02d13e65e 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1317,7 +1317,7 @@ https://github.com/mhinz/vim-crates/,,
 https://github.com/vim-crystal/vim-crystal/,HEAD,
 https://github.com/OrangeT/vim-csharp/,,
 https://github.com/ap/vim-css-color/,,
-https://github.com/jjo/vim-cue/,,
+https://github.com/cue-lang/vim-cue/,,
 https://github.com/itchyny/vim-cursorword/,,
 https://github.com/ehamberg/vim-cute-python/,,
 https://github.com/tpope/vim-dadbod/,,
