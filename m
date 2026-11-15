From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: render agent boolean settings as flags
Date: Sun, 15 Nov 2026 16:04:37 +0000
Message-ID: <588356.r5911626852@nixpkgs.nixlore.dev>
In-Reply-To: <588356@nixpkgs.nixlore.dev>
References: <588356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588356#pullrequestreview-5911626852
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. However, #588356, #588351 and #588354 all collide by adding `gnupgSettingsFormat` at the same place so you'll have to edit after any one of them goes in.

Reviewed-by: savyajha <savyajha@users.noreply.github.com>
