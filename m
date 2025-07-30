From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: update pnpm.fetchDeps hash
Date: Wed, 30 Jul 2025 09:59:03 +0000
Message-ID: <426407.c3135629086@nixpkgs.nixlore.dev>
In-Reply-To: <426407@nixpkgs.nixlore.dev>
References: <426407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426407#issuecomment-3135629086
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix is at https://github.com/NixOS/nixpkgs/pull/429554 which makes sure PNPM doesn't use hard links, I don't think it's related to Lix changes
