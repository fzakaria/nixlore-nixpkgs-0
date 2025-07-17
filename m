From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use jlink to create a Temurin with OpenJFX
Date: Thu, 17 Jul 2025 22:17:35 +0000
Message-ID: <426225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426225
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the NixOS JVM Matrix group, @emilazy suggested that it might be possible to add OpenJFX support to `temurin-bin` by using `jlink` to add it and create a new package.

This issue is a reminder or invitation to try this approach. I can try to add more detail if anyone is interested.

This is related to Issue #313216 and the effort to migrate Darwin to `temurin-bin` from `zulu`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426225
