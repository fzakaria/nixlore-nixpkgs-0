From: "alex" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] doc/readme: improve call-to-action for documentation help
Date: Fri, 09 Oct 2026 09:16:13 +0000
Message-ID: <572065.patch.e6ca9b84c33f@nixpkgs.nixlore.dev>
In-Reply-To: <572065@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065/commits/e6ca9b84c33f4f2a653c558ebbaf1dda9751ab79
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/doc/README.md b/doc/README.md
index 032df28340b6..fb2e22ecfca4 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -10,7 +10,10 @@ There are renderings for the [rolling release](https://nixos.org/manual/nixpkgs/
 
 > [!NOTE]
 >
-> We are actively restructuring our documentation to be more beginner friendly.
+> The Documentation Team is working on making the documentation more accessible, coherent, and beginner-friendly.
+> Consult the [vision](https://github.com/NixOS/nix.dev/tree/master/maintainers/vision.md).
+>
+> If you would like to help, [get in touch](#getting-help) with the Documentation Team!
 >
 
 We are actively working to generate reference documentation from the [doc-comments](https://github.com/NixOS/rfcs/blob/master/rfcs/0145-doc-strings.md) present in code, which also lets you view it locally with the `:doc` command in `nix repl`, e.g.:
@@ -432,3 +435,5 @@ Check the [list of possible replacement patterns](https://github.com/executableb
 ## Getting help
 
 If you need documentation-specific help or reviews, ping [@NixOS/documentation-team](https://github.com/orgs/nixos/teams/documentation-team) on your pull request.
+
+The official communication channels are available at the [official NixOS website](https://nixos.org/community/teams/documentation/), under `Contact`.
