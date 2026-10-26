From: "dcunited001" <dcunited001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Mon, 26 Oct 2026 16:10:12 +0000
Message-ID: <563157.c6420920563@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-6420920563
X-GitHub-Login: dcunited001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe setting `clr.localGpuTargets` to save some build time

I wondered how to do this lol thanks. The tip to build in a nix shell helps as well.

In TheRock, it mentions needing 200GB, but if I restrict targets, the builds are much smaller, right?
