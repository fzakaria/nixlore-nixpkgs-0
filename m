From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use after free when parsing EDNS options in Lua
Date: Mon, 13 Apr 2026 18:35:28 +0000
Message-ID: <505615.c4238739229@nixpkgs.nixlore.dev>
In-Reply-To: <505615@nixpkgs.nixlore.dev>
References: <505615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505615#issuecomment-4238739229
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/507601 and https://github.com/NixOS/nixpkgs/pull/507809.
