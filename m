From: "that-richan" <that-richan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] revue: init at 0.42.0
Date: Thu, 12 Nov 2026 13:02:38 +0000
Message-ID: <587188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587188
X-GitHub-Login: that-richan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revue is a native desktop app for reviewing pull requests on GitHub, Bitbucket Cloud and Forgejo. I'm its author and will maintain it here.

Homepage: https://revue.cleangame.dev

The package was drafted with Claude Code (claude-opus-5-5), then reviewed and tested by me.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files (`revue --version`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587188
base-commit: 7381cd43da3fc0216b9a9d5e15a17e655c23ca47
