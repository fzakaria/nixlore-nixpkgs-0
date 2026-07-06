From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-25.11] oauth2-proxy: 7.15.2 -> 7.15.3"
Date: Mon, 06 Jul 2026 19:29:17 +0000
Message-ID: <539052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539052
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#530520

```
go: go.mod requires go >= 1.26.0 (running go 1.25.10; GOTOOLCHAIN=local)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539052
base-commit: 0921fdb3e13e40fe25fbc52b89661a9d6d32ac68
