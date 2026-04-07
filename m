From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix: apply patches for GHSA-g3g9-5vj6-r3gj
Date: Tue, 07 Apr 2026 18:01:53 +0000
Message-ID: <507672.c4201171803@nixpkgs.nixlore.dev>
In-Reply-To: <507672@nixpkgs.nixlore.dev>
References: <507672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507672#issuecomment-4201171803
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xokdvium: is there a particular reason the commit messages and filenames dropped the CVE-2025-46416 reference?

> This addresses CVE-2025-46416, a long-standing privilege
> escalation that allowed a cooperating FOD/outside process to race
> filesystem operations via abstract unix sockets.
