From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.4.21.2 -> 0.4.23.1
Date: Tue, 01 Sep 2026 03:25:27 +0000
Message-ID: <558194.c5488441561@nixpkgs.nixlore.dev>
In-Reply-To: <558194@nixpkgs.nixlore.dev>
References: <558194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558194#issuecomment-5488441561
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, that should be better.

@deftdawg I looked at that patch and cleaned it up a little--in true clanker fashion, it was being worried about backwards compatibility for paths when that isn't really an issue. Can you run this version through and see if it behaves?
