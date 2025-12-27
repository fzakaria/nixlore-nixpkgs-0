From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/freshrss: improve + nixosTests.freshrss: improve
Date: Sat, 27 Dec 2025 17:29:23 +0000
Message-ID: <474594.c3694111897@nixpkgs.nixlore.dev>
In-Reply-To: <474594@nixpkgs.nixlore.dev>
References: <474594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474594#issuecomment-3694111897
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos/tests/freshrss/extensions.nix test is using none-auth and failing to eval.
