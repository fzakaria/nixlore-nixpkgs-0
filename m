From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 05 Mar 2026 20:31:52 +0000
Message-ID: <496325.c4007598187@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#issuecomment-4007598187
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I've moved my config to this module in https://frodux.dev/Frodux/nixos/pulls/772, it has properly registered, picked up a job, and is working on it. First test with `docker` as a runner working as expected.
