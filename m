From: "Gernomaly" <Gernomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mautrix-bluesky: init at 25.10, mautrix-gvoice: init at 26.11, mautrix-irc: init at 0-unstable-2026-11-16, mautrix-linkedin: init at 26.11, mautrix-twitter: init at 26.09, mautrix-zulip: init at 25.11
Date: Mon, 26 Oct 2026 00:24:02 +0000
Message-ID: <579016.c6405476904@nixpkgs.nixlore.dev>
In-Reply-To: <579016@nixpkgs.nixlore.dev>
References: <579016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579016#issuecomment-6405476904
X-GitHub-Login: Gernomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the bridges using "olm-3.2.16" they fail to build if not specifically allowed. I can build them separately, but not in one go.
