From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] 915resolution: use https for homepage
Date: Wed, 11 Nov 2026 09:13:03 +0000
Message-ID: <586629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586629
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __915resolution__ homepage from HTTP to HTTPS.
Verified that the link works correctly. 

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Checked that `https://915resolution.mango-lang.org/` returns 200 OK.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586629
base-commit: 5698ca349f0637956db52d9482ac6182a05a9836
