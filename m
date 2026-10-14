From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Wed, 14 Oct 2026 13:33:30 +0000
Message-ID: <569770.r5518728656@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#pullrequestreview-5518728656
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@shamil2 I strongly believe these should not be separate packages but an upgrade of existing ones like we do for every major upgrade of most of other packages. There should be a strong reason to make it separate and as I am following up the changes on opencode closely, I don't see this is the case. Please change the PR to be a regular upgrade instead.
