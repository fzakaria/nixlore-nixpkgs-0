From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-api-python-client: 2.185 -> 2.188
Date: Sat, 24 Jan 2026 19:40:53 +0000
Message-ID: <481400.c3795403874@nixpkgs.nixlore.dev>
In-Reply-To: <481400@nixpkgs.nixlore.dev>
References: <481400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481400#issuecomment-3795403874
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt this required the addition of `postFetch` to make it work across platforms (not a straight update). Kindly take a look.
