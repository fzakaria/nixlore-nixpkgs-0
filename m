From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: use absolute path in thumbnailer files
Date: Sun, 08 Feb 2026 23:21:46 +0000
Message-ID: <480060.c3868548345@nixpkgs.nixlore.dev>
In-Reply-To: <480060@nixpkgs.nixlore.dev>
References: <480060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480060#issuecomment-3868548345
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would think using absolute paths is preferable for thumbnailers similarly to systemd services, though the [proposed specification change](https://gitlab.freedesktop.org/xdg/xdg-specs/-/merge_requests/99) does not appear to voice a preference. It might be nice to ask for clarification on [GNOME Discourse](https://discourse.gnome.org/c/development/5).
