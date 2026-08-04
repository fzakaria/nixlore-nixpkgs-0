From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uu-shadow: init at 0.6.0
Date: Tue, 04 Aug 2026 02:29:01 +0000
Message-ID: <546635.r4850056854@nixpkgs.nixlore.dev>
In-Reply-To: <546635@nixpkgs.nixlore.dev>
References: <546635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546635#pullrequestreview-4850056854
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd probably have done it in two different commits, but if you could amend the commit to mention in the body that it's also dropping the `uutils-login` package, that would be great IMO.

It's not an issue for users, it's more for people like me who have a tendency to grep for commits messages when they look for something. 😊

Reviewed-by: just1602 <just1602@users.noreply.github.com>
