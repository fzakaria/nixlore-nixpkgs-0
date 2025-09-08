From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.pytest-asyncio
Date: Mon, 08 Sep 2025 14:26:19 +0000
Message-ID: <441146.c3266589605@nixpkgs.nixlore.dev>
In-Reply-To: <441146@nixpkgs.nixlore.dev>
References: <441146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441146#issuecomment-3266589605
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to fix this you need to package https://github.com/samypr100/backports.asyncio.runner. Feel free to open a PR.
