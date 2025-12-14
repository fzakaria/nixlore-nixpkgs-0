From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Sun, 14 Dec 2025 18:53:34 +0000
Message-ID: <437992.c3651810006@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3651810006
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is now working on [yet another rewrite](https://github.com/Stremio/stremio-linux-shell/tree/refactor/gtk4), this time using gtk4 and libadwaita, but using CEF instead of webkitgtk.

So talking about the different rewrites might get a little confusing from now on. To help keep track of them, I created a little overview in the description of #468728 which I'll try to keep updated as upstream continues working on the app. Hopefully this will make things a bit easier!
