From: "TropheusJ" <TropheusJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on service start
Date: Sat, 31 Oct 2026 02:00:17 +0000
Message-ID: <581156.c6537509572@nixpkgs.nixlore.dev>
In-Reply-To: <581156@nixpkgs.nixlore.dev>
References: <581156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581156#issuecomment-6537509572
X-GitHub-Login: TropheusJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realized I still had `nixpkgs-vr` applied. Issue persists after disabling it.
I'm also using the proprietary nvidia drivers, which is probably relevant.
