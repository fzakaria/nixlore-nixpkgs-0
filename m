From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime4: openssl-1.1.1w is marked as insecure
Date: Mon, 30 Nov 2026 16:56:13 +0000
Message-ID: <595459.c7285460805@nixpkgs.nixlore.dev>
In-Reply-To: <595459@nixpkgs.nixlore.dev>
References: <595459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595459#issuecomment-7285460805
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was known when OpenSSL 1.1.1 was marked as insecure. https://github.com/NixOS/nixpkgs/issues/210452

OpenSSL 1.1.1 has already been dropped as a dependency for Sublime Text 4. https://github.com/NixOS/nixpkgs/pull/531298
