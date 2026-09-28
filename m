From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: missing icon fix gnome wayland.nix
Date: Mon, 28 Sep 2026 10:52:29 +0000
Message-ID: <566693.c5868444851@nixpkgs.nixlore.dev>
In-Reply-To: <566693@nixpkgs.nixlore.dev>
References: <566693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566693#issuecomment-5868444851
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the point is that the StartupWMClass changed upstream, so we need to adapt, or GNOME doesn't know the icon opened that window.
