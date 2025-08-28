From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensearch-py: fix build by cherrypicking upstream fix commit
Date: Thu, 28 Aug 2025 04:39:22 +0000
Message-ID: <437778.c3231853114@nixpkgs.nixlore.dev>
In-Reply-To: <437778@nixpkgs.nixlore.dev>
References: <437778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437778#issuecomment-3231853114
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437778`
Commit: `fc07cb429368eb276b15ff17a61889512214f2fd`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- open-webui
- open-webui.dist
- parsedmarc
- parsedmarc.dist
- python312Packages.awswrangler
- python312Packages.awswrangler.dist
- python313Packages.awswrangler
- python313Packages.awswrangler.dist

  :white_check_mark: 4 packages built:

- python312Packages.opensearch-py
- python312Packages.opensearch-py.dist
- python313Packages.opensearch-py
- python313Packages.opensearch-py.dist
