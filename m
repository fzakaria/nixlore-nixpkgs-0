From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xkeyboard-config: option `fkeys:basic_13-24` does not work
Date: Tue, 26 Aug 2025 16:41:24 +0000
Message-ID: <436730.c3224946150@nixpkgs.nixlore.dev>
In-Reply-To: <436730@nixpkgs.nixlore.dev>
References: <436730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436730#issuecomment-3224946150
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, `while true; ydotool key '183:0'; sleep 0.3; end` does not produce any results in xev for me

I will open an issue in hyprland
