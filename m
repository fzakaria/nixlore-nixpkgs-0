From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.caio: 0.12.9 -> 0.12.10
Date: Sat, 24 Oct 2026 18:11:06 +0000
Message-ID: <578381.c6387755753@nixpkgs.nixlore.dev>
In-Reply-To: <578381@nixpkgs.nixlore.dev>
References: <578381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578381#issuecomment-6387755753
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 578381`
Commit: [`024323b91b4ed8d422785a9422a477944fcca88f`](https://github.com/NixOS/nixpkgs/commit/024323b91b4ed8d422785a9422a477944fcca88f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/024323b91b4ed8d422785a9422a477944fcca88f..pull/578381/head))
Merge: [`ffdc3be88f9f875e76ae1ff24973096e0d9e6d4a`](https://github.com/NixOS/nixpkgs/commit/ffdc3be88f9f875e76ae1ff24973096e0d9e6d4a)

Triggered by @fabaff (116184)
Logs: https://github.com/fabaff/nixpkgs-review-gha/actions/runs/40113492711/attempts/1

---
### `x86_64-linux`
:x: 12 packages failed to build:

- calendar-cli
- gtg
- errands
- open-web-calendar
- prefect
- python314Packages.caldav
- python314Packages.niquests
- python314Packages.prefect
- python314Packages.urllib3-future
- python313Packages.prefect
- tests.home-assistant-components.caldav
- tests.home-assistant-components.velbus
:white_check_mark: 16 packages built:

- python313Packages.aiofile
- python313Packages.caio
- home-assistant-custom-components.ha_mcp_tools
- python313Packages.niquests
- python313Packages.caldav
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.urllib3-future
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.caio
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.velbus-aio
- music-assistant
- tests.home-assistant-components.litterrobot

---
### `aarch64-linux`
:x: 4 packages failed to build:

- prefect
- python314Packages.prefect
- python313Packages.prefect
- tests.home-assistant-components.velbus
:white_check_mark: 24 packages built:

- errands
- gtg
- calendar-cli
- open-web-calendar
- python313Packages.aiofile
- python313Packages.caio
- home-assistant-custom-components.ha_mcp_tools
- python313Packages.niquests
- python313Packages.caldav
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.urllib3-future
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.caio
- python314Packages.caldav
- python314Packages.niquests
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.urllib3-future
- python314Packages.velbus-aio
- tests.home-assistant-components.litterrobot
- tests.home-assistant-components.caldav
- music-assistant

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- prefect
- python313Packages.prefect
- python314Packages.prefect
:white_check_mark: 10 packages built:

- python313Packages.aiofile
- python313Packages.caio
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.caio
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.velbus-aio
