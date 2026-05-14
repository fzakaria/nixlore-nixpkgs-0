From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] furmark: 2.3.0.0 -> 2.10.2
Date: Thu, 14 May 2026 10:45:02 +0000
Message-ID: <518580.c4449959066@nixpkgs.nixlore.dev>
In-Reply-To: <518580@nixpkgs.nixlore.dev>
References: <518580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518580#issuecomment-4449959066
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me, thanks! idk though if they won't murder us for that `ln` workaround, but this package is already quite cursed, so should be fine I guess.
Could you also update aarch64 to v2.10.1 and squash the formatting change?
and I'm wondering if we should leave i686 as is or remove it if it's not getting updates anymore.
