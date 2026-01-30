From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: move "generic" DM unit to its own option set
Date: Fri, 30 Jan 2026 16:22:20 +0000
Message-ID: <480050.c3824565430@nixpkgs.nixlore.dev>
In-Reply-To: <480050@nixpkgs.nixlore.dev>
References: <480050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480050#issuecomment-3824565430
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-pick https://github.com/NixOS/nixpkgs/pull/484678 or wait for it to make it to channels, or set `services.displayManager.enable = mkForce false`.
