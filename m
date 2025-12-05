From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix cygwin build
Date: Fri, 05 Dec 2025 20:26:27 +0000
Message-ID: <468210.c3618492579@nixpkgs.nixlore.dev>
In-Reply-To: <468210@nixpkgs.nixlore.dev>
References: <468210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468210#issuecomment-3618492579
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect you will want to use the Unix build system for Cygwin?

What I meant was that this package built _before_ this PR, but the PR makes it output the right things.
