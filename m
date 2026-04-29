From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] librechat: mark vulnerable
Date: Wed, 29 Apr 2026 11:47:47 +0000
Message-ID: <513974.c4343383519@nixpkgs.nixlore.dev>
In-Reply-To: <513974@nixpkgs.nixlore.dev>
References: <513974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513974#issuecomment-4343383519
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it's very unfortunate, but necessary to make users aware of the security issues if we can't fix them. :(

We can still remove them if we figure out a way to backport them (which might be just backporting the new fetcher version, if possible).
