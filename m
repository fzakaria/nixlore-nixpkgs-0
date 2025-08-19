From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-console: crash when exiting kgx application + other gtk apps
Date: Tue, 19 Aug 2025 12:15:23 +0000
Message-ID: <434889.c3200518356@nixpkgs.nixlore.dev>
In-Reply-To: <434889@nixpkgs.nixlore.dev>
References: <434889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434889#issuecomment-3200518356
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. Does it also completely crash the gnome session (mutter) for you when you click on "Force Quit"?
It doesn't just exclusively happen when closing applications. I can reproduce it by closing the "confirm deletion" prompt in nautilus.
