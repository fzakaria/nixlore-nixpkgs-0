From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.ms-python.vscode-python-envs.src
Date: Sun, 02 Aug 2026 12:16:44 +0000
Message-ID: <533228.c5157791569@nixpkgs.nixlore.dev>
In-Reply-To: <533228@nixpkgs.nixlore.dev>
References: <533228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533228#issuecomment-5157791569
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my NixOS config I actually have an overlay with newer versions of some VSCode extensions (and their hashes). I think I've run into hash mismatch issues with some of Microsoft's extensions even when I was fetching them as platform-specific.
