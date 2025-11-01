From: "falko" <falko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camunda-modeler: 5.39.0 -> 5.42.0
Date: Sat, 01 Nov 2025 06:29:13 +0000
Message-ID: <451940.r3406896550@nixpkgs.nixlore.dev>
In-Reply-To: <451940@nixpkgs.nixlore.dev>
References: <451940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451940#pullrequestreview-3406896550
X-GitHub-Login: falko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried `nix-build -A camunda-modeler https://github.com/r-ryantm/nixpkgs/archive/c9254ac92a7c72554641a8adb1dbc88270513f36.tar.gz && /nix/store/ysgqklj923w89ajkn27pdqg17vrb350x-camunda-modeler-5.40.1/bin/camunda-modeler --no-sandbox` and that worked fine.

Reviewed-by: falko <falko@users.noreply.github.com>
