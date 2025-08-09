From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_floorp_11.29.0_=E2=86=92_12.1.4?=
Date: Sat, 09 Aug 2025 13:49:38 +0000
Message-ID: <431292.c3170754499@nixpkgs.nixlore.dev>
In-Reply-To: <431292@nixpkgs.nixlore.dev>
References: <431292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431292#issuecomment-3170754499
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unfortunate because even the current version 11.29.0 in the unstable repo continuously crashes.

Have you ensured that you pull in the latest version available on master, i.e. with LTO disabled as per https://github.com/NixOS/nixpkgs/pull/422814 ?

As that seems to have fixed the crashes for everyone.
