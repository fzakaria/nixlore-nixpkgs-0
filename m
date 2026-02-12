From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] js8call: replace with js8call-improved
Date: Thu, 12 Feb 2026 22:24:39 +0000
Message-ID: <489709.c3893720287@nixpkgs.nixlore.dev>
In-Reply-To: <489709@nixpkgs.nixlore.dev>
References: <489709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489709#issuecomment-3893720287
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, done. That simplified my later cherry-picks, but now package `cloudlog` is left without a maintainer, is that okay or should I also cherry-pick 73197c5a15ed91595109fc3e6a12c0112292a4e9?

567e8dfd8eddc5468e6380fc563ab8a27422ab1d causes hundreds of conflicts so I skipped that one.
