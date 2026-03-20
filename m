From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyLoad: Arbitrary File Write via Path Traversal in edit_package()
Date: Fri, 20 Mar 2026 23:18:18 +0000
Message-ID: <497793.c4101415577@nixpkgs.nixlore.dev>
In-Reply-To: <497793@nixpkgs.nixlore.dev>
References: <497793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497793#issuecomment-4101415577
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie I no longer have interest in maintaining pyload, and updating it would require packaging new dependencies, so as is I'd drop the package (and the NixOS service you're the maintainer of) unless you're willing to maintain it.
