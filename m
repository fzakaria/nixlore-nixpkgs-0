From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: prune node_modules
Date: Wed, 10 Dec 2025 13:21:36 +0000
Message-ID: <469568.r3562524883@nixpkgs.nixlore.dev>
In-Reply-To: <469568@nixpkgs.nixlore.dev>
References: <469568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469568#pullrequestreview-3562524883
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks cool on first glance, great closure reduction!
Eventually we might want to think about producing multiple outputs on mastodon, e.g. the streaming code would only be needed on machines running the streaming service etc.

Reviewed-by: erictapen <erictapen@users.noreply.github.com>
