From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: useXkbConfig writes store path, shown at boot password prompt
Date: Wed, 10 Jun 2026 02:01:01 +0000
Message-ID: <529189.c4665770956@nixpkgs.nixlore.dev>
In-Reply-To: <529189@nixpkgs.nixlore.dev>
References: <529189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529189#issuecomment-4665770956
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it seems, I should report it to plymouth instead?
(As long as they render it as string, and don't handle it as path)
