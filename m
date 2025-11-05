From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Wed, 05 Nov 2025 21:42:36 +0000
Message-ID: <458867.c3493627672@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#issuecomment-3493627672
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458867 --package go_1_24.tests --package go_1_25.tests`
Commit: `533ab22ff06ccc348eb395404e9c19fed53d91c2`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- go_1_24.tests.athens
- go_1_24.tests.athens-bin-type
- go_1_24.tests.skopeo
- go_1_24.tests.skopeo-bin-type
- go_1_24.tests.version
- go_1_25.tests.athens
- go_1_25.tests.athens-bin-type
- go_1_25.tests.skopeo
- go_1_25.tests.skopeo-bin-type
- go_1_25.tests.version
