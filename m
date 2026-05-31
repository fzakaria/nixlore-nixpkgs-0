From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onepassword-sdk: add py.typed for PEP 561 compliance
Date: Sun, 31 May 2026 05:38:51 +0000
Message-ID: <526222.c4585835033@nixpkgs.nixlore.dev>
In-Reply-To: <526222@nixpkgs.nixlore.dev>
References: <526222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526222#issuecomment-4585835033
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Can you review this method for adding the `py.typed` into the package? It's working locally for my LSP. I've also created the upstream https://github.com/1Password/onepassword-sdk-python/pull/226 to include it natively.
