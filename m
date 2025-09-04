From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal-update.yaml Warp-Terminal auto update and rebuild.
Date: Thu, 04 Sep 2025 14:57:50 +0000
Message-ID: <440135.c3254127432@nixpkgs.nixlore.dev>
In-Reply-To: <440135@nixpkgs.nixlore.dev>
References: <440135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440135#issuecomment-3254127432
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, this package is still outdated

I assume you mean the update hasn't reached the channel you are using for your system?

To be clear, https://github.com/NixOS/nixpkgs/pull/439546 _has_ been merged into `master`, but at the time of writing isn't in all unstable channels yet.

> When will the update occur?

You can track which channels it has made it to using a "nixpkgs PR tracker", such as https://nixpkgs-tracker.ocfox.me/?pr=439546 or https://nixpk.gs/pr-tracker.html?pr=439546

If you want notifications, there's also a matrix bot that allows you to "subscribe" to merged nixpkgs PRs (`@nixpkgs-bot:maralorn.de`).
