From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract-21: lock llvm to 20 and update jextract to latest JDK21 commit
Date: Mon, 11 May 2026 22:59:32 +0000
Message-ID: <469841.c4425840098@nixpkgs.nixlore.dev>
In-Reply-To: <469841@nixpkgs.nixlore.dev>
References: <469841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469841#issuecomment-4425840098
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just remove `jextract-21`. It's unsupported and FFM wasn't even finalized until JDK 22 which is also unsupported.
