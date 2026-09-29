From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Tue, 29 Sep 2026 15:00:40 +0000
Message-ID: <539560.c5892856914@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-5892856914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, insecure packages can still be installed. So the package is not non-functional, just known to have vulnerabilities. If you read and understand #544172 and accept the risk, you can just continue running 2.7.5 for now.

and it must be compiled from source, so it is all around rather annoying and irritating.

I think the breakage already done to immich to stable users is higher than this PR and realistically updating immich fixes more than it can break.
