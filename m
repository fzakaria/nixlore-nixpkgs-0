From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamedig: init at 5.3.3-unstable-2026-11-16
Date: Sun, 22 Nov 2026 23:23:54 +0000
Message-ID: <467867.c7087543469@nixpkgs.nixlore.dev>
In-Reply-To: <467867@nixpkgs.nixlore.dev>
References: <467867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467867#issuecomment-7087543469
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current master and rebuilt (`--check`, so rebuilt from scratch) on `x86_64-linux` and `aarch64-linux`. Both build without changes, and `gamedig` runs (`{"error":"No game specified"}` without arguments).
