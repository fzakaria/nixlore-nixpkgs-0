From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterlite-core: 0.7.6 -> 0.8.0
Date: Wed, 24 Jun 2026 16:04:49 +0000
Message-ID: <534820.c4791283746@nixpkgs.nixlore.dev>
In-Reply-To: <534820@nixpkgs.nixlore.dev>
References: <534820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534820#issuecomment-4791283746
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [ran `nixpkgs-review-gha`](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/28077439422), but it's failing on [aarch64-darwin](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/28077439422/job/83143881238#logs) because it's apparently timing out while building `python3.14-xarray`.
