From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.3.58 -> 0.3.80
Date: Tue, 29 Jul 2025 15:23:34 +0000
Message-ID: <429273.c3133023500@nixpkgs.nixlore.dev>
In-Reply-To: <429273@nixpkgs.nixlore.dev>
References: <429273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429273#issuecomment-3133023500
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no doubt that there is an issue related to Octokit (see issue #428586 for reference). However, the root cause remains unclear. Is this an upstream problem, an issue with Bun itself, or simply related to how we are using Bun to install the node_modules? Understanding the exact source of the problem will allow us to address it more effectively.
