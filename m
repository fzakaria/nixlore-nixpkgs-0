From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: 1.2.74 -> 1.2.76
Date: Sat, 04 Apr 2026 13:32:40 +0000
Message-ID: <506524.r4058516048@nixpkgs.nixlore.dev>
In-Reply-To: <506524@nixpkgs.nixlore.dev>
References: <506524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506524#pullrequestreview-4058516048
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All the failures are preexisting. The relevant diff between version just changes behavior of freeing surfaces which shouldn't break anything.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
