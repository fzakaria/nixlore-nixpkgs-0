From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23.libllvm: disable dsymutil codesign test
Date: Sun, 20 Sep 2026 23:37:04 +0000
Message-ID: <552246.c5753574309@nixpkgs.nixlore.dev>
In-Reply-To: <552246@nixpkgs.nixlore.dev>
References: <552246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552246#issuecomment-5753574309
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m going to go ahead and merge this. It’ll be needed if we’re going to bump the default LLVM to LLVM 23, and it’s a problem regardless for those who need it for other reasons.
