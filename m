From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: use env vars instead of config file
Date: Wed, 01 Oct 2025 14:49:08 +0000
Message-ID: <445176.c3356798818@nixpkgs.nixlore.dev>
In-Reply-To: <445176@nixpkgs.nixlore.dev>
References: <445176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445176#issuecomment-3356798818
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are the options in `settings` exactly what's now going to be in `environment` or are they spelled differently? E.g. would it make sense to set `settings.WEBHOOK_URL`?
