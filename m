From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x: patch CVE-2026-134856; libretro.snes9x: 0-unstable-2026-09-24 -> 0-unstable-2026-12-04
Date: Fri, 27 Nov 2026 22:20:01 +0000
Message-ID: <593317.c7229237819@nixpkgs.nixlore.dev>
In-Reply-To: <593317@nixpkgs.nixlore.dev>
References: <593317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593317#issuecomment-7229237819
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO this should go to upstream instead of us keeping a patch

I've sent the same patch upstream, but it is still open, that is why it is vendored.
https://github.com/snes9xgit/snes9x/pull/1112

I don't mind waiting for it to be merged, or switching the PR to marking as `knownVulnerabilities` instead.
