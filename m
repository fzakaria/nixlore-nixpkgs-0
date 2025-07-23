From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: 4.7.0.0 -> 4.8.0.0
Date: Wed, 23 Jul 2025 00:01:39 +0000
Message-ID: <427479.c3105187990@nixpkgs.nixlore.dev>
In-Reply-To: <427479@nixpkgs.nixlore.dev>
References: <427479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427479#issuecomment-3105187990
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This depends on https://github.com/NixOS/nixpkgs/pull/427592. Rebasing on top of this fixes all the failed builds for me (at least on x86, I can't run nixpkgs-review on arm).
