From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.celery: remove pytest-xdist due to hangs w/o sandbox
Date: Sat, 18 Apr 2026 21:27:44 +0000
Message-ID: <511212.r4135103531@nixpkgs.nixlore.dev>
In-Reply-To: <511212@nixpkgs.nixlore.dev>
References: <511212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511212#pullrequestreview-4135103531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine this roughly doubles test time. Why not only remove it for darwin?
