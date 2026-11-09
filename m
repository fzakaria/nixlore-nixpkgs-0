From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vinyl-cache: extract vtest into separate package
Date: Mon, 09 Nov 2026 16:58:52 +0000
Message-ID: <585579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585579
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 9.1.0, upstream recommends that packagers extract vtest (formerly a submodule) into its own package. https://vinyl-cache.org/docs/9.1/whats-new/changes-9.1.html#whatsnew-changes-9-1-vtest

Do make it into 26.11, that change has not yet been done when packaging 9.1.0 in #585578.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585579
