From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vengi-tools: 0.1.0 -> 0.4.0
Date: Tue, 03 Mar 2026 11:50:49 +0000
Message-ID: <494363.r3882075074@nixpkgs.nixlore.dev>
In-Reply-To: <494363@nixpkgs.nixlore.dev>
References: <494363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494363#pullrequestreview-3882075074
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does not build currently.
Also, there are warnings of unused direct dependencies.

I would guess that from release 0.1.0 to 0.4.0 the dependencies have changed (some got removed, hence the warnings, some got added, hence the build error). But haven't looked into it, just my guess.
