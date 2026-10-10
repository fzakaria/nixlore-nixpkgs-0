From: "thegu5" <thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caddy: per-plugin hashes
Date: Sat, 10 Oct 2026 17:47:05 +0000
Message-ID: <572558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572558
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `caddy.withPlugins`, and have noticed that I have to manually update the hash every now and then (presumably due to go version updates and other things?). It would be nice if each plugin had its own FOD and hash instead.

Maintainers: @stepbrobd @techknowlogick @ryan4yin

---
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572558
