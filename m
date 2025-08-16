From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: SoXt 1.3.2a (unstable as for 2019) -> 1.4.2
Date: Sat, 16 Aug 2025 09:16:57 +0000
Message-ID: <434123.c3193521896@nixpkgs.nixlore.dev>
In-Reply-To: <434123@nixpkgs.nixlore.dev>
References: <434123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434123#issuecomment-3193521896
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has changed to https://github.com/coin3d/soxt, so the current derivation wont build anymore.

I haven't depended on soxt since 2019, so a change of maintainer is in order. Required changes should be trivial, though; I'll gladly sign off on a PR.
