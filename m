From: "alex" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] doc/readme: remove reference to state of docs wrt one sentence per line
Date: Fri, 09 Oct 2026 09:16:22 +0000
Message-ID: <572065.patch.fcc7e8ca6333@nixpkgs.nixlore.dev>
In-Reply-To: <572065@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065/commits/fcc7e8ca633355ec200d2c509839667ad8c070b0
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/styleguide.md | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/doc/styleguide.md b/doc/styleguide.md
index f8ec9fe8b4b0..05233df4c966 100644
--- a/doc/styleguide.md
+++ b/doc/styleguide.md
@@ -325,10 +325,6 @@ It makes reviews and suggestions much easier, since GitHub's review system is ba
 A single line break on source markdown renders output in the same line.
 Two consecutive line breaks will render a line break in the output.
 
-Not everything has been migrated to this format yet.
-Please always use it for new content.
-When changing existing content, update formatting if possible, in a separate commit.
-
 ### Writing procedures
 
 One instruction per sentence. Don't pack multiple actions into one sentence.
