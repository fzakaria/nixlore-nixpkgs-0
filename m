From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Headscale: Add a way to specify externalConfig using configPath option
Date: Tue, 20 Jan 2026 10:45:35 +0000
Message-ID: <478692.c3772218962@nixpkgs.nixlore.dev>
In-Reply-To: <478692@nixpkgs.nixlore.dev>
References: <478692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478692#issuecomment-3772218962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not going to work for headplane for which we need this option. We want to expose the generated config for that. I am going to pursue and then we can rebase and take a look at this PR.
