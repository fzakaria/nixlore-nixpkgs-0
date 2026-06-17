From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.beta: 595.45.04 -> 595.80
Date: Wed, 17 Jun 2026 19:47:48 +0000
Message-ID: <530231.c4734572917@nixpkgs.nixlore.dev>
In-Reply-To: <530231@nixpkgs.nixlore.dev>
References: <530231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530231#issuecomment-4734572917
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a beta release: https://forums.developer.nvidia.com/t/current-graphics-driver-releases/28500

You're probably looking for the `nvidiaPackages.bleeding_edge` driver, which supercedes the beta driver if the stable releases are newer.
