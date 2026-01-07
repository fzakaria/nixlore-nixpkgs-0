From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.latest: 580.119.02 -> 590.48.01
Date: Wed, 07 Jan 2026 20:27:00 +0000
Message-ID: <472497.c3720648788@nixpkgs.nixlore.dev>
In-Reply-To: <472497@nixpkgs.nixlore.dev>
References: <472497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472497#issuecomment-3720648788
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@decromo The 580 driver is an LTS driver so Nvidia will continue providing bugfixes and kernel compatibility for a while. We will probably add a `legacy580` package once production moves past 580.
