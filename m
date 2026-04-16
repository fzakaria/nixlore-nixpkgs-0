From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerca: 0-unstable-2025-05-21 -> 0.3.3
Date: Thu, 16 Apr 2026 16:34:09 +0000
Message-ID: <453387.r4122652122@nixpkgs.nixlore.dev>
In-Reply-To: <453387@nixpkgs.nixlore.dev>
References: <453387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453387#pullrequestreview-4122652122
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```console
> ./cerca-x86_64-linux/bin/cerca write-defaults -config "$PWD/cerca.toml" -data-dir "$PWD/data"
> ./cerca-x86_64-linux/bin/cerca -dev
Serving forum on :8277
```
https://github.com/user-attachments/assets/ac6e4477-a8a5-4bd9-9c35-0d8f50c4b654

https://github.com/user-attachments/assets/b5a5c28b-91a4-436c-8369-7721099a3951

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453387`
Commit: `47885cabb977222c27ac24b4df7c372a8af98967`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cerca

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cerca

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- cerca

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- cerca

Reviewed-by: kachick <kachick@users.noreply.github.com>
