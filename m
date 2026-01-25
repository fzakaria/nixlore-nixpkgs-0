From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejabberd: 26_10 database dep hashes
Date: Sun, 25 Jan 2026 11:04:47 +0000
Message-ID: <483598.r3703723980@nixpkgs.nixlore.dev>
In-Reply-To: <483598@nixpkgs.nixlore.dev>
References: <483598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483598#pullrequestreview-3703723980
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Please consider using the `updateScript` next time. Manually updating `rebar-deps.nix` may miss some newly added/removed dependencies

Reviewed-by: chuangzhu <chuangzhu@users.noreply.github.com>
