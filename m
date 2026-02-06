From: "ioitiki" <ioitiki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flyctl: 0.3.209 -> 0.4.7
Date: Fri, 06 Feb 2026 20:21:38 +0000
Message-ID: <487743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487743
X-GitHub-Login: ioitiki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Update flyctl from 0.3.209 to 0.4.7
- Disable tests that require rake and other tools unavailable in the sandbox
- Add `HOME` export for shell completion generation in `postInstall`

## Things done
- [x] Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487743
base-commit: 00c21e4c93d963c50d4c0c89bfa84ed6e0694df2
