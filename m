From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yourkit-java
Date: Tue, 31 Mar 2026 01:53:50 +0000
Message-ID: <472978.c4159272265@nixpkgs.nixlore.dev>
In-Reply-To: <472978@nixpkgs.nixlore.dev>
References: <472978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472978#issuecomment-4159272265
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an issue with how the upstream manages its URLs. On YourKit's [download page](https://www.yourkit.com/download/), only the latest URL is available, and the links to all older versions become stale quickly.
