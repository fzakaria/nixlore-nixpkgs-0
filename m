From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport to release-26.05] {hister,nixos/hister,nixosTests.hister}: init at 0.17.0
Date: Fri, 14 Aug 2026 09:44:37 +0000
Message-ID: <552601.c5291892135@nixpkgs.nixlore.dev>
In-Reply-To: <552601@nixpkgs.nixlore.dev>
References: <552601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552601#issuecomment-5291892135
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the:

```diff
-+    maintainers = with lib.maintainers; [ _4evy ];
++    maintainers = with lib.maintainers; [ FlameFlag ];
```

https://github.com/NixOS/nixpkgs/pull/540773 still isn't merged, so I need to use my old name
