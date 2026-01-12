From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rassumfrassum: init at 0.3.3
Date: Mon, 12 Jan 2026 10:08:54 +0000
Message-ID: <470255.c3737771854@nixpkgs.nixlore.dev>
In-Reply-To: <470255@nixpkgs.nixlore.dev>
References: <470255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470255#issuecomment-3737771854
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470255`
Commit: `ac235a0fcd6275284140a8803f04c300b8075ab4`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- rassumfrassum
- rassumfrassum.dist

---

Error logs: `aarch64-darwin`

rassumfrassum
<pre>  - codeaction-aggregation
  - drop-tardy-notification
  - drop-tardy-response
  - file-watcher-filtering
  - late-diagnostics-from-s2
  - out-of-order-diagnostics
  - parallel-server-requests
  - python-preset
  - rass-originated-request
  - rename-routing
  - server-crash
  - server-request
  - serverinfo-merge
  - textdocumentsync-full-wins
Skipped tests:
  - basedpyright+ruff+codebook
  - basedpyright+ruff+codebook-streaming
  - be-careful-when-merging-dianostics
  - ts-preset
  - ts-preset-streaming</pre>
