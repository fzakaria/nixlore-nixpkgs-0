From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 20.2.4 -> 21.2.0
Date: Sat, 31 Oct 2026 19:20:04 +0000
Message-ID: <581408.c6548007894@nixpkgs.nixlore.dev>
In-Reply-To: <581408@nixpkgs.nixlore.dev>
References: <581408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581408#issuecomment-6548007894
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added 2 NixOS VM test flakiness fixes I found during automatic testing.

One is fixed by making the NixOS Ceph module system depenencies a bit better.
