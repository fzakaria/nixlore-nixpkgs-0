From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxmatcheq-lv2: mark as linux-only
Date: Wed, 12 Nov 2025 15:24:37 +0000
Message-ID: <460919.c3522499303@nixpkgs.nixlore.dev>
In-Reply-To: <460919@nixpkgs.nixlore.dev>
References: <460919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460919#issuecomment-3522499303
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know what the issue is with nixpkgs-review-gha?
https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/19300613888
```
### `x86_64-linux`
:white_check_mark: *No rebuilds*
jq: error: Could not open file /home/runner/.cache/nixpkgs-review/pr-460919/report.json: No such file or directory
Error: Process completed with exit code 2.
```
