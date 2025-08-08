From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: packaging cleanup
Date: Fri, 08 Aug 2025 17:43:16 +0000
Message-ID: <432010.c3168836108@nixpkgs.nixlore.dev>
In-Reply-To: <432010@nixpkgs.nixlore.dev>
References: <432010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432010#issuecomment-3168836108
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It ran out of space :( I don't think I can rebuild all the dependencies myself. However the changes _should_ only affect the `installCheck` phase of the git drv itself.
