From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `mercurial.tests.mercurial-tests`
Date: Sat, 05 Dec 2026 15:28:50 +0000
Message-ID: <489951.c7440462141@nixpkgs.nixlore.dev>
In-Reply-To: <489951@nixpkgs.nixlore.dev>
References: <489951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489951#issuecomment-7440462141
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should now be solved with:
- https://github.com/NixOS/nixpkgs/pull/597942 on master, and
- https://github.com/NixOS/nixpkgs/pull/597956 on release-26.11.
