From: "udaykurien" <udaykurien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: UI renders no text
Date: Mon, 27 Jul 2026 07:58:08 +0000
Message-ID: <546204.c5088764677@nixpkgs.nixlore.dev>
In-Reply-To: <546204@nixpkgs.nixlore.dev>
References: <546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546204#issuecomment-5088764677
X-GitHub-Login: udaykurien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm this. I've observed this after the latest update (26.05.20260724.597283a → 26.05.20260725.f7a2e42).

- On Hyprland, Firefox and Librewolf (run in normal mode) are missing text in the address bar. Firefox's hamburger menu doesn't show anything when clicked.
- Firefox run is safe mode is fine.
- Firefox's own refresh (removes add-ons etc) doesn't help.
- Firefox works without noticeable issues on the same system with  XFCE.
