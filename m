From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: 2.8.1 -> 3.3.0
Date: Sat, 14 Mar 2026 19:20:52 +0000
Message-ID: <494240.c4061191469@nixpkgs.nixlore.dev>
In-Reply-To: <494240@nixpkgs.nixlore.dev>
References: <494240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494240#issuecomment-4061191469
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small heads-up: there was an [earlier PR](https://github.com/NixOS/nixpkgs/pull/481541) by @XYenon updating dasel from 2.8.1 to 3.2.1 (Jan 18, approved Jan 27). Since it wasn't marked for auto-merge until Mar 10, this PR updating to 3.3.0 ended up being merged first and superseded it.

Also worth noting that dasel v3 introduces breaking changes, so it may be helpful to add a short note in the release notes per the contributing guidelines.

Just wanted to flag this so @XYenon's earlier work doesn't go unnoticed.
