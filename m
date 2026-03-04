From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Wed, 04 Mar 2026 17:11:14 +0000
Message-ID: <494791.rc2885023461@nixpkgs.nixlore.dev>
In-Reply-To: <494791.rc2884491649@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev> <494791.rc2884491649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#discussion_r2885023461
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/repair_org.msgpack-msgpack-core_lockfiles.patch b/pkgs/by-name/pk/pkl/repair_org.msgpack-msgpack-core_lockfiles.patch

https://github.com/NixOS/nixpkgs/issues/462850#issuecomment-3972284348

I ran `./gradlew updateDependencyLocks` and cherry-picked only the msgpack changes
