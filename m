From: "ivarmedi" <ivarmedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass: init at 14.2.0
Date: Thu, 18 Jun 2026 14:37:13 +0000
Message-ID: <442730.c4743052576@nixpkgs.nixlore.dev>
In-Reply-To: <442730@nixpkgs.nixlore.dev>
References: <442730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442730#issuecomment-4743052576
X-GitHub-Login: ivarmedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright @dotlambda, @fraggerfox. I removed the commit that added `__structuredAttrs = true;`m which leaves https://github.com/NixOS/nixpkgs/commit/5ba89d5ce2e0f7863a289940c19a0d4ac67c9e1d. That should make the comments from `nixpkgs-review` valid again. Thanks!
