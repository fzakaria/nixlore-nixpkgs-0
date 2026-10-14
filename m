From: "capsudo" <capsudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.3.73 -> 4.3.160
Date: Wed, 14 Oct 2026 15:13:41 +0000
Message-ID: <561494.rc4272637610@nixpkgs.nixlore.dev>
In-Reply-To: <561494.rc4224800030@nixpkgs.nixlore.dev>
References: <561494@nixpkgs.nixlore.dev> <561494.rc4224800030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561494#discussion_r4272637610
X-GitHub-Login: capsudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix

ok I'll submit another PR for this specifically. Yes I did test various things (WM_CLASS, URI scheme beeper://, app id etc...) on both wayland and X11 but not on KDE tbh, only Gnome. I'll also search for existing issues related to the launcher name.
