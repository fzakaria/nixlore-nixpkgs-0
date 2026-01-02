From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add rust opt-in
Date: Fri, 02 Jan 2026 20:08:42 +0000
Message-ID: <476300.r3623820788@nixpkgs.nixlore.dev>
In-Reply-To: <476300@nixpkgs.nixlore.dev>
References: <476300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476300#pullrequestreview-3623820788
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Given the upstream intent is to shake loose problems with using Rust in Git, I'm tempted to suggest we should make `rustSupport` default to true...

Reviewed-by: me-and <me-and@users.noreply.github.com>
