From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: faugus-launcher: winetricks launched through the program won't start
Date: Mon, 04 May 2026 02:26:37 +0000
Message-ID: <514470.c4367847343@nixpkgs.nixlore.dev>
In-Reply-To: <514470@nixpkgs.nixlore.dev>
References: <514470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514470#issuecomment-4367847343
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's going to try using the `winetricks` in your version of Proton. You can see the path `protonfixes/files/bin/winetricks` in the logs. GE-Proton10-34 works for me, but I've had an issue with another version with a different error message. Maybe try using another Proton version to see if that works better?

I tried multiple and none of them work, including GE 10-34. Also Proton GE Latest crashes when I try running it, seems like it doesn't get downloaded?
