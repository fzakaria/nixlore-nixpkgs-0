From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterlab-git: 0.52.0 -> 0.54.0
Date: Thu, 30 Jul 2026 18:48:59 +0000
Message-ID: <547220.c5134954973@nixpkgs.nixlore.dev>
In-Reply-To: <547220@nixpkgs.nixlore.dev>
References: <547220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547220#issuecomment-5134954973
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it make sense to `inherit src version` from one of the packages to the other? This only applies if they always release in lockstep

Yes, that makes sense. Thanks for the suggestion. I’ve made the change.
