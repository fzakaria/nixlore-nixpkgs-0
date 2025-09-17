From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mautrix-{gmessages,meta,signal,slack,whatsapp}: remove olm in favor of goolm
Date: Wed, 17 Sep 2025 07:25:33 +0000
Message-ID: <443522.c3301656501@nixpkgs.nixlore.dev>
In-Reply-To: <443522@nixpkgs.nixlore.dev>
References: <443522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443522#issuecomment-3301656501
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to put my vote in against this change. AFAIK goolm is still considered experimental by upstream. IMO we shouldn't make that the default in nixpkgs as long as upstream hasn't blessed it for production usage.
