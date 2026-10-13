From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tine: init at 0.6.2
Date: Tue, 13 Oct 2026 16:44:37 +0000
Message-ID: <544077.c6150524790@nixpkgs.nixlore.dev>
In-Reply-To: <544077@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077#issuecomment-6150524790
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about calling the systemd one `systemd-tine`? However, I think we could also change the name of the note taking app to something like `tine-notes`.

That’s a good idea; `amutable-tine` works well.

As for renaming this package, the AUR has this packaged as [`tine-outliner`](https://aur.archlinux.org/packages/tine-outliner). May be good to rename to avoid confusion (especially if someone later packages Amutable `tine` as bare ‘tine’).
