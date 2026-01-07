From: "moritzrfs" <moritzrfs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bentopdf: init at 1.15.4
Date: Wed, 07 Jan 2026 20:41:53 +0000
Message-ID: <477863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477863
X-GitHub-Login: moritzrfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Init `bentopdf` at 1.15.4.

[Bentopdf](https://github.com/alam00000/bentopdf) is a privacy-first PDF toolkit.
This PR adds the package to `pkgs/by-name` and adds myself (`moritzrfs`) as the maintainer.

## Things done

- Built on platform:
- [x] x86_64-linux
- Tested, as applicable:
- [x] Package builds successfully via `nix-build -A bentopdf`
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477863
base-commit: 8280bbec83cb9c23750b88dc2b07b4a378e665ea
