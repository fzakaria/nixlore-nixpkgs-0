From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: include the `tokenizer` extension
Date: Mon, 21 Jul 2025 10:03:01 +0000
Message-ID: <427092.c3096002267@nixpkgs.nixlore.dev>
In-Reply-To: <427092@nixpkgs.nixlore.dev>
References: <427092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427092#issuecomment-3096002267
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification. I'll let this as is for the moment, I also opened a PR against upstream to add the missing dependency in the `require` section of `composer.json` to avoid the issue in the future.
