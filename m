From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: disable structuredAttrs
Date: Wed, 16 Jul 2025 12:20:14 +0000
Message-ID: <425561.c3078330705@nixpkgs.nixlore.dev>
In-Reply-To: <425561@nixpkgs.nixlore.dev>
References: <425561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425561#issuecomment-3078330705
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's true, but `outputs` has a special meaning when `__structuredAttrs = true`...
