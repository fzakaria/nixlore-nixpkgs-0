From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6Packages.qodeassist-plugin: init at 0.6.1
Date: Tue, 26 Aug 2025 18:50:49 +0000
Message-ID: <436235.c3225339636@nixpkgs.nixlore.dev>
In-Reply-To: <436235@nixpkgs.nixlore.dev>
References: <436235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436235#issuecomment-3225339636
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436235`
Commit: `dd348d10eb4c2d0ac386a99c117f9bfdacfbfb25`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)

  :white_check_mark: 3 packages built:

- kdePackages.qode-assist (qt6Packages.qode-assist)
- qtcreator
- qtcreator.dev
