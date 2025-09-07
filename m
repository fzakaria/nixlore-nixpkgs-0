From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Update to perl 5.42.0
Date: Sun, 07 Sep 2025 11:58:54 +0000
Message-ID: <440860.c3263722847@nixpkgs.nixlore.dev>
In-Reply-To: <440860@nixpkgs.nixlore.dev>
References: <440860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440860#issuecomment-3263722847
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like `perl-updates` is out of date and doesn't contain the latest CI changes from `master`, yet. This should be fixed on master already.

Thanks, rebasing perl-updates against staging did the trick!
