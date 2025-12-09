From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: 1.0.15 -> 1.3.0
Date: Tue, 09 Dec 2025 08:53:43 +0000
Message-ID: <468565.c3631081353@nixpkgs.nixlore.dev>
In-Reply-To: <468565@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565#issuecomment-3631081353
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand. The "Overview" pane works correctly and find `distrobox` and `podman` in PATH, while "Terminal" pane still tries to locate `distrobox` in `/bin` and `/usr/bin`. I didn't see such hardcoded behavior in code...
