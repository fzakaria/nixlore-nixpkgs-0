From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] command-code: init at 1.19.0
Date: Mon, 03 Aug 2026 21:31:31 +0000
Message-ID: <548781.r4848727299@nixpkgs.nixlore.dev>
In-Reply-To: <548781@nixpkgs.nixlore.dev>
References: <548781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548781#pullrequestreview-4848727299
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

do we really want yet another slopcoded proprietary harness in nixpkgs? and especially one that doesn't vendor its own lockfiles? i think things like this are more appropriate for the NUR. merging this would make nixpkgs materially worse for all consumers
