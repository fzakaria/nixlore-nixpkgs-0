From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] signal-desktop: 8.9.1 -> 8.13.0
Date: Fri, 05 Jun 2026 19:10:23 +0000
Message-ID: <528419.c4634664167@nixpkgs.nixlore.dev>
In-Reply-To: <528419@nixpkgs.nixlore.dev>
References: <528419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528419#issuecomment-4634664167
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `gn` here is too old. I think we can just leave it be, 25.11 will be EOL before this version expires.
