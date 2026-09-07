From: "CoconutTrebuchet" <CoconutTrebuchet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: Tray Icon not showing on KDE Plasma 6.11+ since bump, using wrong Electron version
Date: Mon, 07 Sep 2026 20:46:35 +0000
Message-ID: <558235.c5575493108@nixpkgs.nixlore.dev>
In-Reply-To: <558235@nixpkgs.nixlore.dev>
References: <558235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558235#issuecomment-5575493108
X-GitHub-Login: CoconutTrebuchet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also having this issue, and I am using sway + waybar. My solution was just to switch my vesktop declaration to nixpkgs stable for the time being, I haven't experimented with switching just the electron version yet.
