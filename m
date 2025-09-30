From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 07:55:28 +0000
Message-ID: <447265.c3350490074@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3350490074
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'll try it. I ran the update script to bump to version 2.0.1, but added the line for the vscode extension after that.

@xiaoxiangmoe I ran `nix-shell maintainers/scripts/update.nix --argstr package claude-code` and it didn't show an error for me and successfully updated the vscode extension.
