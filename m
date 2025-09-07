From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nushell: 0.106.1 -> 0.107.0, nushellPlugins.*: update
Date: Sun, 07 Sep 2025 08:51:34 +0000
Message-ID: <439871.c3263598451@nixpkgs.nixlore.dev>
In-Reply-To: <439871@nixpkgs.nixlore.dev>
References: <439871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439871#issuecomment-3263598451
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean generally I can bump all the plugins to their respective latest version, but tbh it feels a bit out of scope for this PR imo, especially for plugins that need patching since the upstream repo is way behind.
Also I am not familar with using plugins in nushell at all, so I have no means to test.

If you strictly want to bump nushell and the plugins in one go, feel free to open a superseding PR that closes mine.
I just wanted 0.107.0 in asap to have the "immediate accept" feature.
