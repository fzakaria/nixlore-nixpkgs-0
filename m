From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scoop-installer: init at 0.5.3
Date: Sat, 26 Sep 2026 09:25:16 +0000
Message-ID: <522935.c5845005722@nixpkgs.nixlore.dev>
In-Reply-To: <522935@nixpkgs.nixlore.dev>
References: <522935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522935#issuecomment-5845005722
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Withdrawing.

Scoop is a Windows application installer. The only functional evidence in this PR is `scoop help`, which proves PowerShell can parse the script under Nix on Linux/Darwin — not that any install/update/uninstall workflow actually works there. I cannot demonstrate a use case beyond printing the help text, so this does not meet my bar for adding and maintaining a package.

Reopen if a real non-Windows workflow can be demonstrated.

Withdrawal comment drafted with AI assistance (OpenCode / MiMo).
