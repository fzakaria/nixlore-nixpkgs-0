From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: drop bundled plugins
Date: Wed, 24 Dec 2025 21:08:36 +0000
Message-ID: <470147.r3611563754@nixpkgs.nixlore.dev>
In-Reply-To: <470147@nixpkgs.nixlore.dev>
References: <470147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470147#pullrequestreview-3611563754
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spotted a minor issue with the error message that doesn't make as much sense now that `addPlugins` doesn't do plugin resolution. (I should really have noticed this in my earlier review, sorry!)

Otherwise, LGTM. Are you good for this to be merged when resolved, or do you want to wait for further input?
