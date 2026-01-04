From: "jrddunbr" <jrddunbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amazon-init: Does not wait for network to be operational
Date: Sun, 04 Jan 2026 17:06:09 +0000
Message-ID: <449166.c3708255147@nixpkgs.nixlore.dev>
In-Reply-To: <449166@nixpkgs.nixlore.dev>
References: <449166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449166#issuecomment-3708255147
X-GitHub-Login: jrddunbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That workaround is not really great. IPv4 addresses cost $0.005/hr ($3.65/month) in AWS these days. I've made a PR to address this issue: https://github.com/NixOS/nixpkgs/pull/476897
