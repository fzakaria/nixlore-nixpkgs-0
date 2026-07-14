From: "dontlookherepls" <dontlookherepls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Tue, 14 Jul 2026 06:21:35 +0000
Message-ID: <437281.c4966013627@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-4966013627
X-GitHub-Login: dontlookherepls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have xwayland installed system-wide. I checked the steam path in /nix/store and the icon folder only has the default cursor. Should I just link the cursor theme of my choice? Or there’s another way via conf.nix?

Edit: the path that you indicated to me olny has the default hicolor cursor, but in the steam-run-[version]-fhsenv-rootfs there’s the cursor of my choice. I don’t know if it can help.
