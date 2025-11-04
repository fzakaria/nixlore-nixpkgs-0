From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightfox-gtk-theme: update tweak variant list
Date: Tue, 04 Nov 2025 14:04:42 +0000
Message-ID: <458430.c3486175259@nixpkgs.nixlore.dev>
In-Reply-To: <458430@nixpkgs.nixlore.dev>
References: <458430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458430#issuecomment-3486175259
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No `gnome-shell`. It is not a needed dependency. If a user is using another DE and the GTK theme has gnome-shell as dependency, you are forcing him/her to install gnome-shell.
