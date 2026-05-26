From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: set Electron window class
Date: Tue, 26 May 2026 19:18:36 +0000
Message-ID: <523536.c4547794793@nixpkgs.nixlore.dev>
In-Reply-To: <523536@nixpkgs.nixlore.dev>
References: <523536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523536#issuecomment-4547794793
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what WM / desktop environment are you in where this is a problem? On gnome this seems to be already working fine. Plus, based on electron issues, it seems like `--class` might not even be a supported argument? (see https://github.com/electron/electron/issues/45866, https://github.com/electron/electron/issues/33155)
