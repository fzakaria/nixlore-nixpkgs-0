From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: use only the system CA store
Date: Thu, 29 Oct 2026 11:20:28 +0000
Message-ID: <576558.c6495256938@nixpkgs.nixlore.dev>
In-Reply-To: <576558@nixpkgs.nixlore.dev>
References: <576558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576558#issuecomment-6495256938
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming back to this since finding out that backporting this change on 26.05 was backwards-incompatible, I also noticed that my wish for a changelog entry wasn't implemented before merging.
> Are we sure that we want to change the default behaviour of THE package manager for Python for all systems, without so much as a changelog note?
