From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/beszel.agent: fix GPU monitoring, expose SKIP_GPU and GPU_COLLECTOR
Date: Thu, 09 Apr 2026 18:10:25 +0000
Message-ID: <508090.c4216429231@nixpkgs.nixlore.dev>
In-Reply-To: <508090@nixpkgs.nixlore.dev>
References: <508090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508090#issuecomment-4216429231
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BonusPlay could you take another look at the changes from the new commit?
I tried to make it as backwards compatible as possible and it should make it manage individual GPU monitoring tools much easier in the future.

The new commit could be considered a draft and I could move it to a new PR.
