From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pyarrow on darwin - possible python bug malloc error
Date: Sat, 15 Nov 2025 17:43:43 +0000
Message-ID: <461396.c3536715303@nixpkgs.nixlore.dev>
In-Reply-To: <461396@nixpkgs.nixlore.dev>
References: <461396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461396#issuecomment-3536715303
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes in #461569 and #461572 but they rebuild enough packages that they're in staging.
