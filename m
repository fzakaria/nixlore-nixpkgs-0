From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sabnzbd: offload config format to pkgs.formats.configobj
Date: Wed, 17 Jun 2026 16:27:09 +0000
Message-ID: <532722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532722
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #531952 is merged, we can stop handrolling our own configobj ini format.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532722
base-commit: ebd2015681b28d37188c88906622adfe3e3e6532
