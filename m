From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.kdeconnect: bluetooth configuration incomplete
Date: Mon, 06 Apr 2026 15:42:37 +0000
Message-ID: <479507.c4193253183@nixpkgs.nixlore.dev>
In-Reply-To: <479507@nixpkgs.nixlore.dev>
References: <479507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479507#issuecomment-4193253183
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also recommend using unstable for this, as KDE Connect's Bluetooth implementation has been substantially reworked.

I updated to NixOS unstable for KDE Connect 25.12.3 (updated from 25.08.3) and KDE Frameworks 6.24.0 (updated from 6.20.0), but still the same: Laptop is connected to phone via Bluetooth, but KDE Connect on both sides does not show the other as potential pairing partner.
