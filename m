From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Tue, 17 Feb 2026 22:29:31 +0000
Message-ID: <491267.c3917408136@nixpkgs.nixlore.dev>
In-Reply-To: <491267@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#issuecomment-3917408136
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding package variants, I don't know that there would be much demand for a version of the package that doesn't contain the closed source AniDB Module. As far as I know this tool is only really used by AniDB users, so the AniDB-related functionality seems fairly critical.
