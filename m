From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: migrate fetchPnpmDeps from fetcherVersion = 1 to fetcherVersion = 3 (part 1)
Date: Fri, 27 Feb 2026 23:55:02 +0000
Message-ID: <494404.c3975766550@nixpkgs.nixlore.dev>
In-Reply-To: <494404@nixpkgs.nixlore.dev>
References: <494404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494404#issuecomment-3975766550
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No new failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494404`
Commit: `4a8caef882d9a23bb5a6dddc0f15d9004b1ce657`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- apache-airflow
- apache-airflow.dist

  :white_check_mark: 15 packages built:

- aonsoku
- apache-answer
- artalk
- authelia
- autoprefixer
- backrest
- clash-verge-rev
- daed
- dorion
- emmet-language-server
- equicord
- etherpad-lite
- fedistar
- lemmy-ui
- signal-desktop
