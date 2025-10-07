From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playball: init at 3.2.0
Date: Tue, 07 Oct 2025 18:29:55 +0000
Message-ID: <449374.r3311403416@nixpkgs.nixlore.dev>
In-Reply-To: <449374@nixpkgs.nixlore.dev>
References: <449374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449374#pullrequestreview-3311403416
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks fine. Tested the basic functionality of the binary and it works.

It seems that the resultant package has many `.ts` files that I suppose are not useful at runtime. Maybe it can be debloated a bit?

Reviewed-by: UlyssesZh <UlyssesZh@users.noreply.github.com>
