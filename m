From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix python makeWrapperArgs with __structuredAttrs
Date: Thu, 22 Oct 2026 00:14:52 +0000
Message-ID: <575801.r5607771251@nixpkgs.nixlore.dev>
In-Reply-To: <575801@nixpkgs.nixlore.dev>
References: <575801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575801#pullrequestreview-5607771251
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm the tauon portion of this fixes a runtime failure, and that the solution seems idiomatic. I can't speak for the rest of the changes, which I have not looked through.

Reviewed-by: alfarelcynthesis <alfarelcynthesis@users.noreply.github.com>
