From: "peedrr" <peedrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Forwardport (?!) to unstable: nodejs_24
Date: Sat, 14 Feb 2026 11:49:35 +0000
Message-ID: <490361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490361
X-GitHub-Login: peedrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aduh95, thank you for your work.

Unstable appears to contain current version plus previous LTS versions. v24 is the current [`Active LTS`](https://nodejs.org/en/about/previous-releases) so this seems to be an omission. Including it would avoid requiring two channels in configs for those primarily using unstable.

Many thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490361
