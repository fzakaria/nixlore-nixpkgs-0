From: "SaulFromRobots" <SaulFromRobots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildMozillaMach: build without local AI dependencies?
Date: Wed, 10 Dec 2025 09:53:52 +0000
Message-ID: <469501.c3636252846@nixpkgs.nixlore.dev>
In-Reply-To: <469501@nixpkgs.nixlore.dev>
References: <469501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469501#issuecomment-3636252846
X-GitHub-Login: SaulFromRobots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on a machine without cudaSupport also takes excessively long, but that's just the regular uncacheable dependencies required for Firefox's main functionality.
