From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpmFetchDeps: print an informational message during build that new fetcherVersion exists
Date: Mon, 08 Jun 2026 00:20:21 +0000
Message-ID: <529335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529335
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Treewides are painful for that purpose cause they require rebuild and hash change, so we should at least advertise existance of new version (e.g. during build) for maintainers

cc @gepbird @Scrumplex

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529335
