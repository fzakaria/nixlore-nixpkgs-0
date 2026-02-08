From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubelify: init at 1.25.9
Date: Sun, 08 Feb 2026 02:05:01 +0000
Message-ID: <488071.rc2778382977@nixpkgs.nixlore.dev>
In-Reply-To: <488071.patch.b9d7e27b7c16@nixpkgs.nixlore.dev>
References: <488071@nixpkgs.nixlore.dev> <488071.patch.b9d7e27b7c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488071#discussion_r2778382977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubelify/update.sh b/pkgs/by-name/cu/cubelify/update.sh

```suggestion
set -euo pipefail
```
