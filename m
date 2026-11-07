From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport staging-nixos-26.05] libressl_4_2: 4.2.1 -> 4.2.3
Date: Sat, 07 Nov 2026 13:49:52 +0000
Message-ID: <584163.c6707769586@nixpkgs.nixlore.dev>
In-Reply-To: <584163@nixpkgs.nixlore.dev>
References: <584163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584163#issuecomment-6707769586
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's marked with rebuild-nixos-tests (presumably due to `netcat`), so i targeted against staging-nixos-26.05 instead of staging-26.05 like i originally did.
