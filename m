From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Fri, 26 Dec 2025 17:55:58 +0000
Message-ID: <451068.c3693172170@nixpkgs.nixlore.dev>
In-Reply-To: <451068@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#issuecomment-3693172170
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is in the repo on the website, but it seems none of my tools on my system see's the package itself. Like it's registered but not connected properly somewhere. When attempting to rebuild my system, it says it's not available. The same goes when attempting to use nixenv. The only way it will install is by using `nix profile add` with the nixpkgs link and even then, I can only launch from the terminal, as no shortcut is created, and I would have to create one myself.
