From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.1.218 -> 2.1.219
Date: Fri, 24 Jul 2026 18:33:47 +0000
Message-ID: <545319.c5073218596@nixpkgs.nixlore.dev>
In-Reply-To: <545319@nixpkgs.nixlore.dev>
References: <545319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545319#issuecomment-5073218596
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/e37c91355438b2704b6ee34f4b22bdc1537f6844) · df67284750fe6e488416438792cc1c3768171e83 → e29c342b51311d226c93f22b5d431f44f707760c

Expand this for a reproducible command.
```sh
npb --base df67284750fe6e488416438792cc1c3768171e83 --head 04ab5deb54538211f87d396072bacd6a4991b3e7 --patch 04ab5deb54538211f87d396072bacd6a4991b3e7...e29c342b51311d226c93f22b5d431f44f707760c -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
