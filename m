From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karabiner-{dk,elements}: update both
Date: Wed, 06 May 2026 02:51:19 +0000
Message-ID: <517113.r4232842620@nixpkgs.nixlore.dev>
In-Reply-To: <517113@nixpkgs.nixlore.dev>
References: <517113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517113#pullrequestreview-4232842620
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates the `karabiner-elements` and `karabiner-dk` package definitions to newer upstream releases, keeping the two related macOS input packages in sync.

**Changes:**
- Bump `karabiner-elements` from `15.7.0` to `16.0.0` and refresh its source hash.
- Bump `karabiner-dk` from `6.6.0` to `6.14.0` and refresh its source hash.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| `pkgs/by-name/ka/karabiner-elements/package.nix` | Updates the packaged Karabiner-Elements release and corresponding fetch hash. |
| `pkgs/by-name/ka/karabiner-dk/package.nix` | Updates the DriverKit companion package release and corresponding fetch hash. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
