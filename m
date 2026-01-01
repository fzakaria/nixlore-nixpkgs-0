From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] various: drop packages unmaintained upstream
Date: Thu, 01 Jan 2026 22:17:02 +0000
Message-ID: <476061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Drop (A-C)

Seing how many packages `figsoda` maintained that haven't been maintained in years, I'm going go create one big PR to target most of them (for now only A-C; might create more in the future), instead of dropping all packages in an individual PR. I'm only going to drop the packages that I am certain are unmaintained and aren't used much.

Part of #458096

## Packages dropped

- `abbreviate`
- `anew`
- `astronomer`
- `catnip-gtk4`
- `cdwe`
- `clima`
- `pactorio`
- `verco`

## Packages I wasn't sure about
- `anko`
- `askalono`
- `binocle`
- `bombardier`
- `cauwugo`
- `cherrybomb`
- `maaslalani`
- `critcmp`
- `csv2svg`
- `csview`
- `csvquote`

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476061
base-commit: 4eec252bad4c69e36b645657fafa711aeb60813d
