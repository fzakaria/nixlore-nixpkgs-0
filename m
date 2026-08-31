From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: resolve transitive dependencies correctly
Date: Mon, 31 Aug 2026 20:20:10 +0000
Message-ID: <558476.c5484028410@nixpkgs.nixlore.dev>
In-Reply-To: <558476@nixpkgs.nixlore.dev>
References: <558476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558476#issuecomment-5484028410
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be a bit difficult to regress as people generally don't remove features. Plus at minimum I would notice downstream as I have a test in Press (and made a workaround in Press for it as well that I will remove once merged).
