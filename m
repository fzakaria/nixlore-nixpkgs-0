From: "MatthewCoder13" <MatthewCoder13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] viber: fix libxshmfence library
Date: Sun, 02 Aug 2026 15:00:34 +0000
Message-ID: <548440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548440
X-GitHub-Login: MatthewCoder13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing library

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Built and ran `viber` locally on NixOS x86_64-linux (confirmed it now launches without missing library errors).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548440
base-commit: 691da7a9b161dcc9e4199816d44eb6400a6942de
