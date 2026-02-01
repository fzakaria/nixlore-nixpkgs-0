From: "danieru-desu" <danieru-desu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: no file selection dialog with "standard dialogs" set to "xdg desktop portal"
Date: Sun, 01 Feb 2026 12:19:20 +0000
Message-ID: <484558.c3830970194@nixpkgs.nixlore.dev>
In-Reply-To: <484558@nixpkgs.nixlore.dev>
References: <484558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484558#issuecomment-3830970194
X-GitHub-Login: danieru-desu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure this isn't an issue with your Qt configuration? Since the flatpak works, it could be because its sandbox is ignoring a broken host config.

i'm pretty sure it's not a qt config issue, as e.g. firefox and kate work as intended. [here](https://gist.github.com/NightH4nter/6ed4bb8b65f141dedf02cbf63ab1bcba) is the relevant part of my config, just to be certain
