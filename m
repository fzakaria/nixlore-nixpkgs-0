From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.32.6 -> 2.33.7
Date: Thu, 13 Aug 2026 12:22:16 +0000
Message-ID: <551097.c5280335905@nixpkgs.nixlore.dev>
In-Reply-To: <551097@nixpkgs.nixlore.dev>
References: <551097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551097#issuecomment-5280335905
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

n8n defaults (and also defaulted before adding the `N8N_RUNNERS_MODE` option) to spinning up internal runners, so it's expected that those are started.
