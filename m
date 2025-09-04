From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpaw: fix darwin build
Date: Thu, 04 Sep 2025 19:06:02 +0000
Message-ID: <439784.c3255190099@nixpkgs.nixlore.dev>
In-Reply-To: <439784@nixpkgs.nixlore.dev>
References: <439784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439784#issuecomment-3255190099
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should see the results shortly actually. Once we confirm that the `x86_64-linux` and `aarch64-linux` builds are working I can just rerun the `*-darwin` builds so that we have a faster loop. Not perfect but its the best we can do without a mac unfortunately.
