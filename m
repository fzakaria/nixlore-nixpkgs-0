From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.langgraph
Date: Sat, 20 Jun 2026 20:16:11 +0000
Message-ID: <533624.c4759873781@nixpkgs.nixlore.dev>
In-Reply-To: <533624@nixpkgs.nixlore.dev>
References: <533624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533624#issuecomment-4759873781
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this. We don't guarantee that you can build an arbitrary package/release if it's not in nixpkgs yet.

I get that, but If I am not mistaken, the version bump to 1.2.5 from https://github.com/NixOS/nixpkgs/pull/531801/changes/1e375972979a3f12553ecd5d4891a807850644db (which is part of the PR you linked) will soon be in nixpkgs (not only on master) too.

According to https://nixpk.gs/pr-tracker.html?pr=531801 it already is in nixos-unstable-small.

Basically I wanted to give a heads-up about the issue before it reaches nixpkgs.
