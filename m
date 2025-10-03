From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.anyio (with gccarch-znver4)
Date: Fri, 03 Oct 2025 18:50:36 +0000
Message-ID: <448125.c3366848186@nixpkgs.nixlore.dev>
In-Reply-To: <448125@nixpkgs.nixlore.dev>
References: <448125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448125#issuecomment-3366848186
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more testing, I found that the order these packages built in is generally random. However the issue is reproducible
