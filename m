From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: generate truststore.jks from cacert
Date: Fri, 23 Oct 2026 11:53:18 +0000
Message-ID: <577763.c6364252631@nixpkgs.nixlore.dev>
In-Reply-To: <577763@nixpkgs.nixlore.dev>
References: <577763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577763#issuecomment-6364252631
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be better to make jabref trust a system keystore instead so that can be updated without rebuilding jabref?
