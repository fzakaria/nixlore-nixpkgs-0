From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: turn off auto-update checks via `makeWrapper`
Date: Fri, 25 Jul 2025 12:50:30 +0000
Message-ID: <428242.r3055286053@nixpkgs.nixlore.dev>
In-Reply-To: <428242@nixpkgs.nixlore.dev>
References: <428242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428242#pullrequestreview-3055286053
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good suggestion :rocket:
Although I think I'd prefer to just patch out the behavior entirely.

The wrappers in nixpkgs are pretty good but they can still cause some issues.

I've got a separate PR I'll push in a bit & cross reference here.
