From: "dunv" <dunv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.ms-python.vscode-python-envs: switch to platform specific binaries
Date: Tue, 02 Jun 2026 09:14:20 +0000
Message-ID: <527062.c4600888216@nixpkgs.nixlore.dev>
In-Reply-To: <527062@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062#issuecomment-4600888216
X-GitHub-Login: dunv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zocker1999NET  this fixes the missing native `pet` binary (the package was fetching the win32-arm64 VSIX) and bumps to the latest release — mind taking a look?
