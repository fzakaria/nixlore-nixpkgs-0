From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Out-of-bounds read when parsing DNS packets via Lua
Date: Mon, 13 Apr 2026 18:35:41 +0000
Message-ID: <505614.c4238740416@nixpkgs.nixlore.dev>
In-Reply-To: <505614@nixpkgs.nixlore.dev>
References: <505614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505614#issuecomment-4238740416
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/507601 and https://github.com/NixOS/nixpkgs/pull/507809.
