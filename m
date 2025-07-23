From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg: Various improvements
Date: Wed, 23 Jul 2025 16:00:17 +0000
Message-ID: <427581.c3109238997@nixpkgs.nixlore.dev>
In-Reply-To: <427581@nixpkgs.nixlore.dev>
References: <427581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427581#issuecomment-3109238997
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-reviewed the changes. There's definitely _more_ that could be done (human condition!), but this PR is strictly increasing test coverage and providing commentary where previously there was none. It doesn't switch the default keyserver, and I wouldn't want to merge that in a PR increasing test coverage in any case.

I think I stand by merging it as-is.
