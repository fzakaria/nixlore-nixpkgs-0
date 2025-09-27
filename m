From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adw-gtk3: 6.3 -> 6.4
Date: Sat, 27 Sep 2025 14:53:40 +0000
Message-ID: <446604.c3341838124@nixpkgs.nixlore.dev>
In-Reply-To: <446604@nixpkgs.nixlore.dev>
References: <446604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446604#issuecomment-3341838124
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lassekongo83/adw-gtk3/compare/v6.3...v6.4

> The GTK4 theme now requires GTK 4.20 or later.

> The GTK4 theme now makes use of CSS `@media` query to apply the dark theme, therefore the version requirement bump. Make sure whatever desktop environment/WM you're using is properly setting the dark xdg-desktop-portal variant. Most major desktop environments should handle this automatically when you select dark from the settings.
