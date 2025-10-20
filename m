From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins: resolve github repository redirects
Date: Mon, 20 Oct 2025 19:03:51 +0000
Message-ID: <453954.patch.f5d9051b031c@nixpkgs.nixlore.dev>
In-Reply-To: <453954@nixpkgs.nixlore.dev>
References: <453954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453954/commits/f5d9051b031c48e9a1cbf5809706de4bbb8f2943
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index cd225e247ce3..0605761caae9 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -730,7 +730,7 @@ https://github.com/danymat/neogen/,HEAD,
 https://github.com/NeogitOrg/neogit/,,
 https://github.com/Shougo/neoinclude.vim/,,
 https://github.com/neomake/neomake/,,
-https://github.com/cdmill/neomodern.nvim/,HEAD,
+https://github.com/casedami/neomodern.nvim/,HEAD,
 https://github.com/Shougo/neomru.vim/,,
 https://github.com/neomutt/neomutt.vim/,HEAD,
 https://github.com/rafamadriz/neon/,,
