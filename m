From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] acme-client: update homepage
Date: Wed, 11 Nov 2026 09:48:42 +0000
Message-ID: <586650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586650
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __acme-client__ homepage to public project page (previous domain is password-protected).

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested: 
  - [x] Checked that `https://wolfsden.cz/project/acme-client.html` returns 200 OK.
  - [x] Built locally with `nix-build -A acme-client`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586650
base-commit: 1865707aad69828ed71a1d4410ab9ad1a8ab1e4d
