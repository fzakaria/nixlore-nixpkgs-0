From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lua 5.4 is end of life
Date: Sat, 03 Oct 2026 09:51:51 +0000
Message-ID: <569726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569726
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://www.lua.org/versions.html#5.4 Lua 5.4 is end of life.

> The last release was 5.4.9, released on 25 Aug 2026. There will be no further releases of Lua 5.4.

We should drop it and migrate consumers to 5.5 where possible before feature freeze on 2026-10-26.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569726
