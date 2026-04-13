From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] net-news-wire: 6.2 -> 7.0.5
Date: Mon, 13 Apr 2026 18:21:21 +0000
Message-ID: <485395.c4238656955@nixpkgs.nixlore.dev>
In-Reply-To: <485395@nixpkgs.nixlore.dev>
References: <485395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485395#issuecomment-4238656955
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DimitarNestorov Thanks for catching that — you're right, it is still a breaking change. Reapplied the backward incompatibility note to the release notes. Also bumped to 7.0.4 while at it.
