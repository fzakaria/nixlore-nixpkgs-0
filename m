From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openssl
Date: Wed, 22 Oct 2025 23:57:08 +0000
Message-ID: <453684.c3434590888@nixpkgs.nixlore.dev>
In-Reply-To: <453684@nixpkgs.nixlore.dev>
References: <453684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453684#issuecomment-3434590888
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stdenv has openssl so alone #453514 won't work until openssl is fixed.
