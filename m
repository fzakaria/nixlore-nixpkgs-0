From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.204.5 -> 0.207.4
Date: Sun, 12 Oct 2025 11:38:34 +0000
Message-ID: <451281.c3394222299@nixpkgs.nixlore.dev>
In-Reply-To: <451281@nixpkgs.nixlore.dev>
References: <451281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451281#issuecomment-3394222299
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux was killed by GHA for some reason, x86_64-darwin failed before even starting the build because of a nix dylib issue unrelaled to this package (unfortunately means I can't reliably use nixpkgs-review-gha for zed-editor, oh well)
