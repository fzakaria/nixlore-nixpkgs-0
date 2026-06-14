From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.jabber: build with OMEMO support
Date: Sun, 14 Jun 2026 19:10:17 +0000
Message-ID: <531487.r4493416665@nixpkgs.nixlore.dev>
In-Reply-To: <531487@nixpkgs.nixlore.dev>
References: <531487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531487#pullrequestreview-4493416665
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped `jabber` to the latest version which vendors `picomemo` so that our override can be simplified a bit.  I also improved the override a bit.

@SeTSeR Could you review the diff and test `jabber`?
