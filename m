From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: drop gnome-themes-extra dependency
Date: Thu, 16 Oct 2025 13:03:42 +0000
Message-ID: <452559.c3410800290@nixpkgs.nixlore.dev>
In-Reply-To: <452559@nixpkgs.nixlore.dev>
References: <452559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452559#issuecomment-3410800290
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably - I'm just going through them slowly and checking that the output is indeed still the same before opening a PR. But of course feel free to go ahead and do it for the other themes you maintain!

My goal is to reduce the use of `gnome-themes-extra` as much as possible before trying to strip the gtk2 part from that package to reduce the chance of breakage.
