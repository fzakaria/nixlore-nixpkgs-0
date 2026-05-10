From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubebuilder: 4.13.1 -> 4.14.0
Date: Sun, 10 May 2026 10:07:37 +0000
Message-ID: <515055.r4259221097@nixpkgs.nixlore.dev>
In-Reply-To: <515055@nixpkgs.nixlore.dev>
References: <515055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515055#pullrequestreview-4259221097
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog: https://github.com/kubernetes-sigs/kubebuilder/releases/tag/v4.14.0
diff: https://github.com/kubernetes-sigs/kubebuilder/compare/v4.13.1...v4.14.0

I don't think we can merge this right now as breaking changes are restricted. The update LGTM though.

nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515055`
Commit: [`6ea69a9cdbb8db8dabd459e90a0085443b87f8b9`](https://github.com/NixOS/nixpkgs/commit/6ea69a9cdbb8db8dabd459e90a0085443b87f8b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ea69a9cdbb8db8dabd459e90a0085443b87f8b9..pull/515055/head))
Merge: [`ead8a94845599d95ecc1309109a8fa10d17ae966`](https://github.com/NixOS/nixpkgs/commit/ead8a94845599d95ecc1309109a8fa10d17ae966)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25625840553

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubebuilder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubebuilder

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kubebuilder

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kubebuilder

</details

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
