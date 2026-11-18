From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add isomarcte
Date: Wed, 18 Nov 2026 08:29:35 +0000
Message-ID: <589102.c6973237251@nixpkgs.nixlore.dev>
In-Reply-To: <589102@nixpkgs.nixlore.dev>
References: <589102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589102#issuecomment-6973237251
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I was told when I did was to make it 2 commits in the same pr and fix the commit history so that the commit where you add yourself comes before the commit there you add yourself as a maintainer to a package. And the adding yourself as a maintainer for a package does not have to be mentioned in the commit title you can just do it as part of add the darwin support, so you should move it all to the pr: https://github.com/NixOS/nixpkgs/pull/589051
