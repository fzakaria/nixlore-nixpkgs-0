From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: unityhub-fhs-env causes font rendering issues
Date: Wed, 15 Oct 2025 02:46:02 +0000
Message-ID: <437455.c3404310510@nixpkgs.nixlore.dev>
In-Reply-To: <437455@nixpkgs.nixlore.dev>
References: <437455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437455#issuecomment-3404310510
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2022.3.22f1

Though it's important to note the editor itself has no font problems (with or without the packages), only the window decorations and system popups

Running ALCOM through the unityhub fhs env also results in the same window decoration font issue, but also makes all the fonts within ALCOM turn into some kind of serif font, so I'm not sure that this is editor specific

I know a friend uses the same unityhub derivation and has no issues with these font packages being added, they are on KDE (wayland) and I am on Hyprland
