From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing-relay: add cert and key option
Date: Wed, 01 Jul 2026 18:38:16 +0000
Message-ID: <513794.c4858990684@nixpkgs.nixlore.dev>
In-Reply-To: <513794@nixpkgs.nixlore.dev>
References: <513794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513794#issuecomment-4858990684
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @Sighery, I applied your patch. I was lazy and just used `pkgs.writeText "key.pem" "XXXX"` so that's why i had no permission issues.

Got it. It's my first time editing any of the nixpkgs modules so I thought maybe there was something weird with my setup that it was working for you but not for me.

Apologies for the bad format/lint. I can confirm I did _not_ run treefmt on it before sending the patch :sweat_smile:
