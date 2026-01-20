From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: fixup and make vscode work
Date: Tue, 20 Jan 2026 15:31:48 +0000
Message-ID: <481670.c3773475681@nixpkgs.nixlore.dev>
In-Reply-To: <481670@nixpkgs.nixlore.dev>
References: <481670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481670#issuecomment-3773475681
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accidently broke aarch64-darwin build. Just fixed that. x86_64-darwin build is still failing from before this PR, but I can't test/debug it as I don't have the hardware
