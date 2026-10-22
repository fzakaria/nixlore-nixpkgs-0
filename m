From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] miniflux: 2.3.3 -> 2.3.4
Date: Thu, 22 Oct 2026 15:59:32 +0000
Message-ID: <577429.r5617121050@nixpkgs.nixlore.dev>
In-Reply-To: <577429@nixpkgs.nixlore.dev>
References: <577429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577429#pullrequestreview-5617121050
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failing cherry-pick check was a false positive caused by GitHub returning a http/500.

VM test passes on `x86_64-linux`.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
