From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: allow extraMakeFlags to have arguments with spaces
Date: Fri, 08 Aug 2025 12:39:08 +0000
Message-ID: <431961.c3167749367@nixpkgs.nixlore.dev>
In-Reply-To: <431961@nixpkgs.nixlore.dev>
References: <431961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431961#issuecomment-3167749367
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could just switch kernel builds to `__structuredAttrs` now, couldn't we, if there's demand like this?
