From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Authorization Bypass in MLflow AJAX Endpoint
Date: Wed, 09 Sep 2026 00:25:40 +0000
Message-ID: <507888.c5593848207@nixpkgs.nixlore.dev>
In-Reply-To: <507888@nixpkgs.nixlore.dev>
References: <507888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507888#issuecomment-5593848207
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `mlflow-server` 3.11.1 and the latest bumps are to 3.15.2 by 9bddf661d0ae on master and 3.12.0 by 1f778585143e on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
