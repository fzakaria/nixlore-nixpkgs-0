From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: replace remarshal with yj where possible
Date: Fri, 28 Nov 2025 13:14:40 +0000
Message-ID: <464514.c3589308818@nixpkgs.nixlore.dev>
In-Reply-To: <464514@nixpkgs.nixlore.dev>
References: <464514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464514#issuecomment-3589308818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using the old remarshal for yaml 1.1. For 1.2 we are using the new one. I am not sure why we don't update that. Also I am not sure we should use a 2 year unmaintained project instead.
