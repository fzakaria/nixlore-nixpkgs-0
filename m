From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: remove geary from default apps selection
Date: Sun, 04 Jan 2026 20:48:28 +0000
Message-ID: <476779.c3708413448@nixpkgs.nixlore.dev>
In-Reply-To: <476779@nixpkgs.nixlore.dev>
References: <476779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476779#issuecomment-3708413448
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other distributions such as Debian, Fedora and Ubuntu do modify the favorite apps selection. For example, fedora doesn't include GNOME Music when we do and replaces Console with Ptyxis, Debian includes libreoffice in its default install. Haven't checked what Arch does yet.

I decided then to use GNOME OS[^1] as reference and they have a helpful screenshot of shell overview which shows Web, Calendar, Files, Software, Text Editor and Calculator. 

This is a fluid situation, but my personal opinion is that the GNOME module in NixOS should be as close to stock as far as reasonably allowed.

[^1]: https://os.gnome.org/

> Also needs release notes.

My mistake, will get right on it. (edit: added)
