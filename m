From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm_1_12: init at 1.12.0
Date: Sun, 01 Nov 2026 17:33:04 +0000
Message-ID: <581676.c6561432592@nixpkgs.nixlore.dev>
In-Reply-To: <581676@nixpkgs.nixlore.dev>
References: <581676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581676#issuecomment-6561432592
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the updated patch and explanation!

I must say i'm still not really a fan of patching that functionality into kanidm and i would still really like to drop them. Even if that means a regression in functionality. :see_no_evil:
Always having to build kanidm twice is a rather painful process and quite annoying. Especially if there is a security issue and you're a bit under time pressure.
