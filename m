From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Tue, 17 Feb 2026 12:59:39 +0000
Message-ID: <484423.c3914576328@nixpkgs.nixlore.dev>
In-Reply-To: <484423@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#issuecomment-3914576328
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm converting this back to draft because I probably need to handle lockfile v1 as well,
write tests, and perhaps try to find a way to avoid having to use makeCacheWritable (?)
