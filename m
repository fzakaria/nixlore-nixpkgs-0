From: "Srylax" <Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-remote-desktop: Not functioning
Date: Wed, 18 Feb 2026 09:46:50 +0000
Message-ID: <490350.c3919763165@nixpkgs.nixlore.dev>
In-Reply-To: <490350@nixpkgs.nixlore.dev>
References: <490350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490350#issuecomment-3919763165
X-GitHub-Login: Srylax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is in correlation to `gnome-remote-desktop-configuration` because I got around it by restarting `gnome-remote-desktop` every time I made a change. I activated the system mode with `grdctl`.
Maybe you can try this: https://discourse.nixos.org/t/cannot-enable-gnome-remote-desktop-no-pkexec/73327
Although it did not work for me
