From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-pass-cli: `Error: Error creating client features` when using gnome-keyring
Date: Thu, 16 Apr 2026 13:55:17 +0000
Message-ID: <497155.c4260612741@nixpkgs.nixlore.dev>
In-Reply-To: <497155@nixpkgs.nixlore.dev>
References: <497155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497155#issuecomment-4260612741
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using a graphical environment you can set `PROTON_PASS_LINUX_KEYRING=dbus` which enables the use of `gnome-keyring`.
