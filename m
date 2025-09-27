From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcw-gmt: 2.1.2 -> 2.2.0 and switch to github
Date: Sat, 27 Sep 2025 19:05:11 +0000
Message-ID: <446740.c3341983483@nixpkgs.nixlore.dev>
In-Reply-To: <446740@nixpkgs.nixlore.dev>
References: <446740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446740#issuecomment-3341983483
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between our package and debian is that they also ship the result of `make build-dcw`, while we actually just ship a copy of the source. Should we do the same?
