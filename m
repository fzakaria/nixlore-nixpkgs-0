From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5: lua5_2_compat -> lua5_5_compat
Date: Thu, 06 Aug 2026 11:12:50 +0000
Message-ID: <502316.r4874011681@nixpkgs.nixlore.dev>
In-Reply-To: <502316@nixpkgs.nixlore.dev>
References: <502316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502316#pullrequestreview-4874011681
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure why I was tagged to review this.  Change looks basically fine.

I'm not marking this as "approve" as I think it might be worth mentioning this in the release notes. But I'm also not marking it as "request changes", as I'm not sure that is necessary either, given [the Lua version history](https://www.lua.org/versions.html) doesn't obviously point to any breaking changes.
