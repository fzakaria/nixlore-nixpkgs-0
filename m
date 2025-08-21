From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] miniflux: 2.2.11 -> 2.2.12
Date: Thu, 21 Aug 2025 18:34:43 +0000
Message-ID: <435601.r3141864943@nixpkgs.nixlore.dev>
In-Reply-To: <435601@nixpkgs.nixlore.dev>
References: <435601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435601#pullrequestreview-3141864943
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A miniflux.tests --system x86_64-linux
/nix/store/27rpnnj7vzbj3igdhppn2f9wbj9cn9sn-vm-test-run-miniflux
~~~

Also did some manual interactive testing.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
