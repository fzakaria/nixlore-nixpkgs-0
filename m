From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebula: 1.10.0 -> 1.10.2
Date: Sat, 24 Jan 2026 23:25:59 +0000
Message-ID: <480761.r3703008428@nixpkgs.nixlore.dev>
In-Reply-To: <480761@nixpkgs.nixlore.dev>
References: <480761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480761#pullrequestreview-3703008428
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The update and the longer timeouts LGTM. If 192.168.1.1 was left in there by accident, you should take it out. If it's there for a good reason, might be worth adding a comment explaining why, but not a blocker.

Reviewed-by: Jaculabilis <Jaculabilis@users.noreply.github.com>
