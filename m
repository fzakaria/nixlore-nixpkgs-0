From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclonedds-python: 0.10.5 -> 0.11.0; fix build
Date: Sun, 22 Feb 2026 21:03:20 +0000
Message-ID: <493107.c3941703177@nixpkgs.nixlore.dev>
In-Reply-To: <493107@nixpkgs.nixlore.dev>
References: <493107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493107#issuecomment-3941703177
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not fully sure if the `disabled` should maybe instead be `broken`, it is based off of https://pypi.org/project/cyclonedds-nightly/#files, which doesn't supply 314 builds,
