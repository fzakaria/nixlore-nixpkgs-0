From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etlegacy-unwrapped: cleanup, remove obsolete things, restore `fakeGit`
Date: Mon, 29 Sep 2025 20:53:09 +0000
Message-ID: <445740.c3349017014@nixpkgs.nixlore.dev>
In-Reply-To: <445740@nixpkgs.nixlore.dev>
References: <445740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445740#issuecomment-3349017014
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you ever try to build the i686 version previously? If not, I was wondering if before we merge this, perhaps you could try building the current package for i686 to confirm it also doesn't work, which would give some reassurance (although not entirely) that there isn't a regression.
