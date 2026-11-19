From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 19 Nov 2026 03:01:30 +0000
Message-ID: <577286.r5968698181@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#pullrequestreview-5968698181
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Some of the comments in the package sound a bit too LLM-generic for my taste, but I won't block this PR over that.

I've tested the previous iterations successfully and was able to log in (on x86_64-linux), and the package also builds on aarch64-linux. (I haven't technically built this exact version on x86_64-linux but rather an updated local version, but they should be more or less identical)

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
