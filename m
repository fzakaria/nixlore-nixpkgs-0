From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass: init at 14.2.0
Date: Thu, 18 Jun 2026 03:09:12 +0000
Message-ID: <442730.c4737451355@nixpkgs.nixlore.dev>
In-Reply-To: <442730@nixpkgs.nixlore.dev>
References: <442730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442730#issuecomment-4737451355
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Wouldn't that mean that the package is effectively broken though?
> 
> Not if we remove `__structuredAttrs = true;`.

I am also fine with this, and I agree in not putting in a work around.

Alright, in that case once @ivarmedi makes this change, anything else that is preventing the merge?
