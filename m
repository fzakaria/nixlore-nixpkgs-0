From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound-full: 1.23.0 -> 1.23.1
Date: Sat, 19 Jul 2025 19:15:21 +0000
Message-ID: <425790.c3092523502@nixpkgs.nixlore.dev>
In-Reply-To: <425790@nixpkgs.nixlore.dev>
References: <425790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425790#issuecomment-3092523502
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `unbound-full` is not used by the NixOS module by default so ECS/`--enable-subnet` is disabled by default. Still we should get this merged ASAP. I am currently building the pacakge tests on my machine
