From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dirsearch: 0.4.3 -> 0.5.0
Date: Tue, 01 Sep 2026 04:49:28 +0000
Message-ID: <558553.c5489059707@nixpkgs.nixlore.dev>
In-Reply-To: <558553@nixpkgs.nixlore.dev>
References: <558553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558553#issuecomment-5489059707
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as i suspected darwin build fails due to missing `__darwinAllowLocalNetworking = true`
