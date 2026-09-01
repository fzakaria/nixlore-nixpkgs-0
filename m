From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.1.252 -> 2.1.257
Date: Tue, 01 Sep 2026 19:52:23 +0000
Message-ID: <558900.c5499559752@nixpkgs.nixlore.dev>
In-Reply-To: <558900@nixpkgs.nixlore.dev>
References: <558900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558900#issuecomment-5499559752
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · d07f0e5e22a02d2e0bd36fdc0f2c0853375fe334 → b4a4376b2b00964d911cbc16245fb893ed6da26a

Expand this for a reproducible command.
```sh
npb --base d07f0e5e22a02d2e0bd36fdc0f2c0853375fe334 --head d07f0e5e22a02d2e0bd36fdc0f2c0853375fe334 --patch d07f0e5e22a02d2e0bd36fdc0f2c0853375fe334...b4a4376b2b00964d911cbc16245fb893ed6da26a -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 4 packages
- `claude-agent-acp`
- `claude-code`
- `vscode-extensions.anthropic.claude-code.tests.bundled-claude-runs`
- `vscode-extensions.anthropic.claude-code`

### `aarch64-linux`

✅ → ✅ · 4 packages
- `claude-agent-acp`
- `claude-code`
- `vscode-extensions.anthropic.claude-code.tests.bundled-claude-runs`
- `vscode-extensions.anthropic.claude-code`

### `aarch64-darwin`

✅ → ✅ · 4 packages
- `claude-agent-acp`
- `claude-code`
- `vscode-extensions.anthropic.claude-code.tests.bundled-claude-runs`
- `vscode-extensions.anthropic.claude-code`
