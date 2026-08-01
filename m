From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arxiv: fix build w/ relaxed deps
Date: Sat, 01 Aug 2026 12:35:40 +0000
Message-ID: <547832.c5151446005@nixpkgs.nixlore.dev>
In-Reply-To: <547832@nixpkgs.nixlore.dev>
References: <547832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547832#issuecomment-5151446005
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reached out to the dev, @lukasschwab, and he kindly bumped `requests`. The fixes here can be avoided if we just bump the version. I will close this one include the version bump on #547844.
