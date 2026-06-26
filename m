From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: skip unix-socket IPC test on darwin
Date: Fri, 26 Jun 2026 06:00:40 +0000
Message-ID: <535492.c4806792599@nixpkgs.nixlore.dev>
In-Reply-To: <535492@nixpkgs.nixlore.dev>
References: <535492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535492#issuecomment-4806792599
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this fails on Darwin unrelated to nix, it should be fixed in cliamp as their go tests would be failing too?
