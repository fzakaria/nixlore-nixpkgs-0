From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasel: fix dependency conflict caused by typer-slim
Date: Sun, 30 Nov 2025 04:54:27 +0000
Message-ID: <466257.r3520937527@nixpkgs.nixlore.dev>
In-Reply-To: <466257@nixpkgs.nixlore.dev>
References: <466257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466257#pullrequestreview-3520937527
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This blows up the package closure for everyone using weasel. I'm working on a better fix.
