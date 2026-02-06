From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] magic-vlsi: 8.3.597 -> 8.3.602
Date: Fri, 06 Feb 2026 16:47:20 +0000
Message-ID: <487686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487686
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add passthru.updateScript for automated updates

https://github.com/RTimothyEdwards/magic/releases/tag/8.3.602

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487686
base-commit: 762a337793398d0bdfcdb19d25ad8abcacd41d9b
