From: "dthelegend" <dthelegend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRGB: RC Version 1.0rc2 fails to build due to new Systemd file installation
Date: Sat, 27 Sep 2025 14:38:57 +0000
Message-ID: <446002.c3341828372@nixpkgs.nixlore.dev>
In-Reply-To: <446002@nixpkgs.nixlore.dev>
References: <446002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446002#issuecomment-3341828372
X-GitHub-Login: dthelegend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the response, sorry for the disturbance, I should have phrased it more like a "heads-up, OpenRGB has changed how they package and will likely need to be changed in future to support it's next release". OpenRGB has been slow to reach 1.0 (no shade, they are doing great work), so I'm not surprised that a lot has changed since 0.9. Either way, I think adding a pkgs.openrgb_1.0 might be suitable as a stopgap, especially if it hits stable early next year (this is speculation on my part).
