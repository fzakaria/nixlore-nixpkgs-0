From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add kacper-uminski, pyml: 20231101 -> 20250807, infer: init at 1.3.0, codechecker: 6.24.0 -> 6.28.0
Date: Thu, 25 Jun 2026 12:22:43 +0000
Message-ID: <535237.c4799150315@nixpkgs.nixlore.dev>
In-Reply-To: <535237@nixpkgs.nixlore.dev>
References: <535237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535237#issuecomment-4799150315
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have set `__structuredAttrs = true;` in infer and put the variables I previously set at top-level into `buildFlags`.  Should I maybe enable `__structuredAttrs` for the other packages too?
