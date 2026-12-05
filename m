From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-26.05] openssl_3_6: backport security patches for 2026-12-01
Date: Sat, 05 Dec 2026 13:39:11 +0000
Message-ID: <596169.c7438914506@nixpkgs.nixlore.dev>
In-Reply-To: <596169@nixpkgs.nixlore.dev>
References: <596169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596169#issuecomment-7438914506
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whispersofthedawn I have a commit on top of your changes here: https://github.com/snue/nixpkgs/commit/a78da5a8b22efb2c9037a22430227ae61a815044

The code changes are clean picks by picking up an additional fix. Only the unit tests required some care.
