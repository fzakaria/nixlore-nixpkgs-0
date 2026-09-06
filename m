From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase{,-gui}: 6.5.1 -> 6.6.3
Date: Sun, 06 Sep 2026 21:54:50 +0000
Message-ID: <497751.r5126736502@nixpkgs.nixlore.dev>
In-Reply-To: <497751@nixpkgs.nixlore.dev>
References: <497751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497751#pullrequestreview-5126736502
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. I was about to submit a similar PR myself.

To avoid this going out of date again, it would also be helpful to provide an `update.sh` script that scrapes the `Packages` file from the URL in the comment. (There are plenty of examples of prior art for that.) However, maybe that should be a separate PR.

Reviewed-by: neilmayhew <neilmayhew@users.noreply.github.com>
