From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm+gnome: settings global XDG_CONFIG_HOME breaks gnome-login
Date: Sat, 27 Jun 2026 16:14:52 +0000
Message-ID: <529995.c4819033892@nixpkgs.nixlore.dev>
In-Reply-To: <529995@nixpkgs.nixlore.dev>
References: <529995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529995#issuecomment-4819033892
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an upstream issue that sounds exactly like the problem you're having: https://gitlab.gnome.org/GNOME/gdm/-/work_items/1072. The author of that issue uses Arch, so it seems like the problem isn't specific to NixOS.
