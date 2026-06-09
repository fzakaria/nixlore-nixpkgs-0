From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.137.0 -> 0.139.0
Date: Tue, 09 Jun 2026 10:27:48 +0000
Message-ID: <529828.c4658843492@nixpkgs.nixlore.dev>
In-Reply-To: <529828@nixpkgs.nixlore.dev>
References: <529828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529828#issuecomment-4658843492
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not exactly sure what is going on. With the explicit `lld` path, it builds now on Darwin, but `nixpkgs-review` still fails, as if picking up an old commit. I'll try again.
