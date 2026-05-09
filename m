From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.av: 16.1.0 -> 17.0.1
Date: Sat, 09 May 2026 20:45:55 +0000
Message-ID: <513194.c4413634853@nixpkgs.nixlore.dev>
In-Reply-To: <513194@nixpkgs.nixlore.dev>
References: <513194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513194#issuecomment-4413634853
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on master:
- yandex-station
- arviz-plots
- viser

Fixed:
- aiortc

Flaky:
- music-assistant
