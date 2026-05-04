From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loadwatch: 1.1-4-g868bd29 -> 1.1-unstable-2026-05-04
Date: Mon, 04 May 2026 19:49:24 +0000
Message-ID: <516512.c4374016924@nixpkgs.nixlore.dev>
In-Reply-To: <516512@nixpkgs.nixlore.dev>
References: <516512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516512#issuecomment-4374016924
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with that. The old versioning is simpler (just `git describe --tags`) but the "-unstable-" versioning is more nixpkgs standard. Btw [debian](https://metadata.ftp-master.debian.org/changelogs//main/l/loadwatch/loadwatch_1.0+1.1alpha1-9_changelog) just does `-std=gnu17` to fix gcc-15 🤠
