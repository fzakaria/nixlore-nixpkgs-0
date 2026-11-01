From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg-server: 21.1.24 -> 21.1.25
Date: Sun, 01 Nov 2026 06:23:23 +0000
Message-ID: <581653.c6554398439@nixpkgs.nixlore.dev>
In-Reply-To: <581653@nixpkgs.nixlore.dev>
References: <581653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581653#issuecomment-6554398439
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing the dance on xvfb. Nothing is broken right now; master and unstable are still on 21.1.24, and the patch is needed for a commit after they cut the release. Several of the CVEs score high though, so you cannot go wrong getting it in quicker.
