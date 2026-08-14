From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] python312: 3.12.13 -> 3.12.14
Date: Fri, 14 Aug 2026 12:25:02 +0000
Message-ID: <552393.c5293254864@nixpkgs.nixlore.dev>
In-Reply-To: <552393@nixpkgs.nixlore.dev>
References: <552393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552393#issuecomment-5293254864
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke cryptography on 3.11/3.12.

b8e8ef279380136c1ceccb4c442afec26d7ef41f
fbc8fd8ee3a085a4dbe937d6d579a07aabc77a93
