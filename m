From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Tue, 28 Jul 2026 15:55:06 +0000
Message-ID: <544859.c5106475297@nixpkgs.nixlore.dev>
In-Reply-To: <544859@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#issuecomment-5106475297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, you fixed a typo and I fixed that when the secret key is supplied via environmentFile, we get a second one which conflicts. Now I hope we should have everything.
