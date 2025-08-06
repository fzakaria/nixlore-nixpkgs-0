From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: move to by-name
Date: Wed, 06 Aug 2025 18:42:12 +0000
Message-ID: <431361.c3161204515@nixpkgs.nixlore.dev>
In-Reply-To: <431361@nixpkgs.nixlore.dev>
References: <431361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431361#issuecomment-3161204515
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We encounter this error with gnugrep and gnupatch and likely a few others. It's a bug in `nixpkgs-vet` in _some_ way, but where exactly I don't know.

- https://github.com/NixOS/nixpkgs/pull/337961#issuecomment-2330277996
