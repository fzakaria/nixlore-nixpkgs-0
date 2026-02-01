From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix pname misuse in urls
Date: Sun, 01 Feb 2026 16:49:07 +0000
Message-ID: <483962.c3831377895@nixpkgs.nixlore.dev>
In-Reply-To: <483962@nixpkgs.nixlore.dev>
References: <483962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483962#issuecomment-3831377895
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the URL was rewritten to a different one, it wouldn't create a rebuild because it's a FOD and the hash hasn't changed. We should somehow verify that the URLs haven't changed.

true, sorry i feel dumb now

thanks for checking that the urls didn't change
