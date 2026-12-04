From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.grapecity.gc-excelviewer: 4.2.66 -> 4.2.67
Date: Fri, 04 Dec 2026 05:28:57 +0000
Message-ID: <594225.r6183895110@nixpkgs.nixlore.dev>
In-Reply-To: <594225@nixpkgs.nixlore.dev>
References: <594225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594225#pullrequestreview-6183895110
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Diff only touches version and hash of vscode-extensions.grapecity.gc-excelviewer (4.2.66 -> 4.2.67)
- [x] Hash matches: prefetched the VSIX from the Marketplace vspackage URL for 4.2.67 and got the same hash
- [x] Marketplace API lists 4.2.67 as the latest version of grapecity.gc-excelviewer, and the VSIX package.json says version 4.2.67, publisher GrapeCity
- [x] Built with nixpkgs-review on x86_64-linux: 1 package built, vscode-extensions.grapecity.gc-excelviewer
- [x] nixfmt --check passes on the changed file

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
