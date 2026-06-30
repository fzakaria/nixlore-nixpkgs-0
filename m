From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Tue, 30 Jun 2026 19:02:37 +0000
Message-ID: <513940.c4847021034@nixpkgs.nixlore.dev>
In-Reply-To: <513940@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#issuecomment-4847021034
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a use case for exposing the builder like you did before.

Please elaborate on that use-case. Why can you not do the same with `.overrideAttrs`, now that I fixed it?

`.overrideAttrs` is essentially exposing the builder. What's missing for your use-case?
