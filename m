From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sagemaker-mlflow: 0.3.0 -> 0.4.0
Date: Wed, 06 May 2026 21:07:02 +0000
Message-ID: <517275.rc3197500193@nixpkgs.nixlore.dev>
In-Reply-To: <517275.patch.345925e5ef2a@nixpkgs.nixlore.dev>
References: <517275@nixpkgs.nixlore.dev> <517275.patch.345925e5ef2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517275#discussion_r3197500193
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix

What's the relationship between https://github.com/mlflow/mlflow/blob/v3.12.0/pyproject.release.toml and https://github.com/mlflow/mlflow/blob/v3.12.0/pyproject.toml? The dependency list varies a lot between these two.
