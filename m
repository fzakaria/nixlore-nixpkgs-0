From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.victron-ble{,-ha-parser}: init at 0.9.3 & 0.4.10
Date: Tue, 17 Feb 2026 16:49:34 +0000
Message-ID: <491110.c3915851394@nixpkgs.nixlore.dev>
In-Reply-To: <491110@nixpkgs.nixlore.dev>
References: <491110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491110#issuecomment-3915851394
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Assistant wants `victron-ble-ha-parser==0.4.9`.

> This bumps the upstream dependency, which includes bugfixes and switches from using bitmask flags for alarm_reason and off_reason to enums.

Breaking change in 0.4.10 :upside_down_face:
