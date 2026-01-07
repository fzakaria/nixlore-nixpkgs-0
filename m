From: "redactedontop" <redactedontop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Wed, 07 Jan 2026 17:48:03 +0000
Message-ID: <474174.c3720032939@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#issuecomment-3720032939
X-GitHub-Login: redactedontop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think we should worry about "no-display manager" later on. Although, PLEASE don't always enable the no-display mgr fix - only for people without one.
XDG_DATA_DIRS looks good.
