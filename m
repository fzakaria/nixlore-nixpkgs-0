From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] vimPlugins: resolve github repository redirects
Date: Thu, 24 Sep 2026 20:15:46 +0000
Message-ID: <566619.patch.45cde8866313@nixpkgs.nixlore.dev>
In-Reply-To: <566619@nixpkgs.nixlore.dev>
References: <566619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566619/commits/45cde886631306c768aa1b7ac2295d3c42d247e6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index c34c4406e0eb..772ea9f1a312 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -351,7 +351,7 @@ https://github.com/Shougo/deol.nvim/,,
 https://github.com/deoplete-plugins/deoplete-clang/,,
 https://github.com/deoplete-plugins/deoplete-dictionary/,,
 https://github.com/ponko2/deoplete-fish/,,
-https://github.com/SevereOverfl0w/deoplete-github/,,
+https://github.com/dkarvik/deoplete-github/,,
 https://github.com/deoplete-plugins/deoplete-go/,,
 https://github.com/Inazuma110/deoplete-greek/,,
 https://github.com/deoplete-plugins/deoplete-jedi/,,
