From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.104.2 -> 1.104.4
Date: Wed, 28 Oct 2026 12:38:47 +0000
Message-ID: <579890.c6469194105@nixpkgs.nixlore.dev>
In-Reply-To: <579890@nixpkgs.nixlore.dev>
References: <579890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579890#issuecomment-6469194105
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume all the newly skipped tests are part of this whole debacle? LGTM otherwise.

Correct.

> since this is a bunch of security fixes could this please be backported to 26.05? thanks!

I agree. Let me get that sorted. It's currently on 1.98.x so this will be a lot of work.

- https://github.com/NixOS/nixpkgs/pull/580040

Please take a look @haku
