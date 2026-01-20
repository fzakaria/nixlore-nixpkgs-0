From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernel updates for 2026-01-17
Date: Tue, 20 Jan 2026 00:15:23 +0000
Message-ID: <481791.c3770510252@nixpkgs.nixlore.dev>
In-Reply-To: <481791@nixpkgs.nixlore.dev>
References: <481791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481791#issuecomment-3770510252
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only looked at 5.15.198's changelog, but there are some entries that sure look like memory vulnerabilities (buffer and stack overflows, use of uninitialized variables, use-after-free, etc.).
