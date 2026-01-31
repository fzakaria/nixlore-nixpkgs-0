From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 29.1.5 -> 29.2.0
Date: Sat, 31 Jan 2026 01:41:49 +0000
Message-ID: <484378.r3731268098@nixpkgs.nixlore.dev>
In-Reply-To: <484378@nixpkgs.nixlore.dev>
References: <484378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484378#pullrequestreview-3731268098
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR only updates `cliHash`, `mobyHash` always needs to be updated, too.
In general, PRs by the bot will not be acceptable until we add a updateScript that takes both hashes into account.
