From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: no file selection dialog with "standard dialogs" set to "xdg desktop portal"
Date: Fri, 30 Jan 2026 03:26:10 +0000
Message-ID: <484558.c3821602421@nixpkgs.nixlore.dev>
In-Reply-To: <484558@nixpkgs.nixlore.dev>
References: <484558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484558#issuecomment-3821602421
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this isn't an issue with your Qt configuration? Since the flatpak works, it could be because its sandbox is ignoring a broken host config.
