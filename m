From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Fri, 16 Oct 2026 14:14:25 +0000
Message-ID: <570550.c6217413000@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6217413000
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they keep it update-to-date I don't worry about it too much. The main gain we get in using nixpkgs openssl in that case is being able to deploy critical patches fast. But it is up to the maintainers to weigh that vs. upstream compat.
