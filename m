From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ufolint: migrate toPythonApplication call to by-name
Date: Tue, 24 Nov 2026 06:57:53 +0000
Message-ID: <592350.c7124472032@nixpkgs.nixlore.dev>
In-Reply-To: <592350@nixpkgs.nixlore.dev>
References: <592350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592350#issuecomment-7124472032
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this part of some treewide migration? Is there any value in this, given that the wrapper is trivial anyway (so does not really help with using the merge bot on the actual package itself)?
