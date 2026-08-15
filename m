From: "YTG1234" <YTG1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] culmus-fancy: init at 0.0.20240129.1
Date: Sat, 15 Aug 2026 10:02:47 +0000
Message-ID: <552619.c5301726744@nixpkgs.nixlore.dev>
In-Reply-To: <552619@nixpkgs.nixlore.dev>
References: <552619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552619#issuecomment-5301726744
X-GitHub-Login: YTG1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Querying through archive.org would probably also require scraping the links in the update script, if we want to have automatic updates, [which is what Debian does](https://salsa.debian.org/hebrew-team/culmus-fancy/-/blob/master/debian/download?ref_type=heads#L5-15). Fonts don't change that much so I think I'll stick to Debian.

In any case that could be a future PR.
