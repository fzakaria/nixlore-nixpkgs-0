From: "ging-dev" <ging-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pantheon: Custom keyboard shortcut not working
Date: Fri, 09 Jan 2026 13:43:38 +0000
Message-ID: <478319.c3728967899@nixpkgs.nixlore.dev>
In-Reply-To: <478319@nixpkgs.nixlore.dev>
References: <478319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478319#issuecomment-3728967899
X-GitHub-Login: ging-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution: we need autostart elementary via xdg autostart: https://github.com/elementary/settings-daemon/blob/main/data/autostart.desktop
