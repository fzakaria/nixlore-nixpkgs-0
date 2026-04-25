From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris-free
Date: Sat, 25 Apr 2026 12:38:57 +0000
Message-ID: <513245.c4319629625@nixpkgs.nixlore.dev>
In-Reply-To: <513245@nixpkgs.nixlore.dev>
References: <513245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513245#issuecomment-4319629625
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's specifically `pkgsi686Linux.openldap` that is failing. I imagine that's why it didn't get caught in the latest staging cycle.
