From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: Use dlopen ELF notes
Date: Fri, 20 Mar 2026 21:14:58 +0000
Message-ID: <500935.r3984123815@nixpkgs.nixlore.dev>
In-Reply-To: <500935@nixpkgs.nixlore.dev>
References: <500935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500935#pullrequestreview-3984123815
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested that vulkan still works with this cherry-picked atop `master`. If this approach works fine for systemd then I don't have anything against using it here.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
