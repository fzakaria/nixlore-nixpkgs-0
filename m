From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: 2.32.64 -> 2.32.66
Date: Sat, 04 Apr 2026 14:46:12 +0000
Message-ID: <506612.r4058566466@nixpkgs.nixlore.dev>
In-Reply-To: <506612@nixpkgs.nixlore.dev>
References: <506612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506612#pullrequestreview-4058566466
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at the diff, I don't expect anything breaking. `pygame`'s tests which are usually sensitive to these bumps also pass with this one.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
