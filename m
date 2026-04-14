From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: init at 0.2.1
Date: Tue, 14 Apr 2026 16:25:35 +0000
Message-ID: <503416.c4245514098@nixpkgs.nixlore.dev>
In-Reply-To: <503416@nixpkgs.nixlore.dev>
References: <503416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416#issuecomment-4245514098
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- Added settings dialog (https://github.com/wayle-rs/wayle/pull/104)
  - I also added a `.desktop` file for `wayle-settings`
- Fix: show correct active workspace after moving workspace to another monitor (https://github.com/wayle-rs/wayle/pull/92)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503416`
Commit: `ceebe3747b61a8dca881e5f64cfab063167cc3ce`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wayle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wayle
