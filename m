From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add package version tests to integration tests
Date: Wed, 17 Sep 2025 09:29:45 +0000
Message-ID: <443216.c3302130592@nixpkgs.nixlore.dev>
In-Reply-To: <443216@nixpkgs.nixlore.dev>
References: <443216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443216#issuecomment-3302130592
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld This is pretty much the established pattern for using `journalctl` in `nixos/tests/`.
