From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unittest-data-provider: drop
Date: Fri, 22 May 2026 13:23:40 +0000
Message-ID: <522862.r4345788232@nixpkgs.nixlore.dev>
In-Reply-To: <522862@nixpkgs.nixlore.dev>
References: <522862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522862#pullrequestreview-4345788232
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should drop this:
- unmaintained (in nixpkgs), and leaf package
- no commit in upstream for the 7 years
- github description mentions "!!! Don't use this, try pytest parameterize instead !!!"
