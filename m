From: "thegu5" <thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime: actually add ffmpeg to PATH
Date: Mon, 26 Oct 2026 20:46:54 +0000
Message-ID: <579377.r5658740208@nixpkgs.nixlore.dev>
In-Reply-To: <579377@nixpkgs.nixlore.dev>
References: <579377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579377#pullrequestreview-5658740208
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just tested, you're right. This fixes transcoding for the browser video player. Thanks for the PR :)

`nix run github:nixos/nixpkgs/pull/579377/head#seanime`

Reviewed-by: thegu5 <thegu5@users.noreply.github.com>
