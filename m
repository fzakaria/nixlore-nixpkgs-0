From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: reenable TLS session tickets
Date: Mon, 12 Oct 2026 06:05:32 +0000
Message-ID: <572861.c6118725822@nixpkgs.nixlore.dev>
In-Reply-To: <572861@nixpkgs.nixlore.dev>
References: <572861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572861#issuecomment-6118725822
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already use OpenSSL 4.0 in our Nginx derivations, defined (obscurely) in `all-packages.nix` for now.
