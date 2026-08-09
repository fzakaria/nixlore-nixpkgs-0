From: "aoqia194" <aoqia194@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: todoist-electron: rename to todoist
Date: Sun, 09 Aug 2026 01:52:45 +0000
Message-ID: <550671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550671
X-GitHub-Login: aoqia194
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `todoist` package currently in stable resolves to an unofficial todoist CLI implementation, while the `todoist-electron` package seems to be the official todoist app. I propose that the official app be named just `todoist`, and the unofficial CLI app be named `todoist-cli` or similar to maintain parity with other package names.

`todoist-electron` maintainers:
- @kylesferrazza
- @pokon548

todoist maintainers:
N/A

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550671
