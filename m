From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-with-extensions: Application Bundle for macOS is x64-only even on aarch64-darwin (Apple Silicon Mac)
Date: Fri, 06 Feb 2026 16:21:39 +0000
Message-ID: <487538.c3861298810@nixpkgs.nixlore.dev>
In-Reply-To: <487538@nixpkgs.nixlore.dev>
References: <487538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487538#issuecomment-3861298810
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor thank you. I will take a look.

@ynty thank you for the detailed report. This should not be happening as we explicitly build (and test) aarch64-darwin vscode.
