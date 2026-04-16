From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Thu, 16 Apr 2026 18:58:30 +0000
Message-ID: <510662.c4262665471@nixpkgs.nixlore.dev>
In-Reply-To: <510662@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#issuecomment-4262665471
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. Should I for now just add a new `mautrix-telegram-go` module then? And then a `mautrix-telegram-go` package that goes with it? Then we can work on migrating all go bridges to a unified modular service or module separately.
