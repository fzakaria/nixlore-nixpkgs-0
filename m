From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.spectacle: segfault upon saving video recording
Date: Tue, 24 Mar 2026 16:02:40 +0000
Message-ID: <464035.c4119470287@nixpkgs.nixlore.dev>
In-Reply-To: <464035@nixpkgs.nixlore.dev>
References: <464035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464035#issuecomment-4119470287
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update within the last week (maybe #499779?) seems to have fixed several crashes with Spectacle, including the screen recording segfault I initially reported.

I'd encourage everyone here to try the latest nixos-unstable & see if Spectacle works as expected. If not, consider opening a separate issue with your own logs, relevant system info/specs, etc.
