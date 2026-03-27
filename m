From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocenaudio: update package hash
Date: Fri, 27 Mar 2026 13:28:47 +0000
Message-ID: <504102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504102
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Things done

Updated the hash to match the source.

The file size and MD5 from the https://www.ocenaudio.com/fileinfo/ocenaudio_debian12.deb page matches the package, but the SHA-1 won't match T_T

I guess the maintainer updated the package without bumping the version (shame on them)


TODO: 
- [ ] cherrypick to unstable

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504102
base-commit: 2b738ec1df23802b98e325b41e6107d030b88bf6
