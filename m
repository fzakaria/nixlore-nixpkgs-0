From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: wrapper drops TZDIR causing applications to fail to parse time zone
Date: Sun, 31 May 2026 02:00:30 +0000
Message-ID: <526193.c4585427872@nixpkgs.nixlore.dev>
In-Reply-To: <526193@nixpkgs.nixlore.dev>
References: <526193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526193#issuecomment-4585427872
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting... I'm assuming this actually might be the cause of an issue I noticed in `citrix-workspace` where my VM "randomly" started switching to the wrong timezone when I come back to my computer...
