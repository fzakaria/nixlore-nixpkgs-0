From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix build
Date: Mon, 19 Oct 2026 17:39:48 +0000
Message-ID: <575619.c6273399789@nixpkgs.nixlore.dev>
In-Reply-To: <575619@nixpkgs.nixlore.dev>
References: <575619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575619#issuecomment-6273399789
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575619 --tests`
Commit: `a7729e867823025234c395169610588240ac69c2`

---
### `x86_64-linux`

  ✅ 16 tests built:

- godot.tests.export-bin-runs (godotPackages.godot.tests.export-bin-runs, godotPackages_4.godot.tests.export-bin-runs, godot_4.tests.export-bin-runs, godotPackages_4_7.godot.tests.export-bin-runs, godot_4_7.tests.export-bin-runs)
- godot.tests.export-runs (godotPackages.godot.tests.export-runs, godotPackages_4.godot.tests.export-runs, godotPackages_4_7.godot.tests.export-runs, godot_4_7.tests.export-runs, godot_4.tests.export-runs)
- godotPackages.export-template.tests.version (godotPackages_4.export-template.tests.version, godotPackages_4_7.export-template.tests.version)
- godot-mono.tests.export-bin-runs (godotPackages.godot-mono.tests.export-bin-runs, godotPackages_4.godot-mono.tests.export-bin-runs, godotPackages_4_7.godot-mono.tests.export-bin-runs, godot_4-mono.tests.export-bin-runs, godot_4_7-mono.tests.export-bin-runs)
- godot-mono.tests.unwrapped.export-runs (godotPackages.godot-mono.tests.unwrapped.export-runs, godotPackages_4.godot-mono.tests.unwrapped.export-runs, godotPackages_4_7.godot-mono.tests.unwrapped.export-runs, godot_4-mono.tests.unwrapped.export-runs, godot_4_7-mono.tests.unwrapped.export-runs)
- godot-mono.tests.version (godotPackages.godot-mono.tests.version, godotPackages_4.godot-mono.tests.version, godotPackages_4_7.godot-mono.tests.version, godot_4-mono.tests.version, godot_4_7-mono.tests.version)
- godotPackages.export-template-mono.tests.version (godotPackages_4.export-template-mono.tests.version, godotPackages_4_7.export-template-mono.tests.version)
- godot-mono.tests.unwrapped.sdk-override.export-runs (godotPackages.godot-mono.tests.unwrapped.sdk-override.export-runs, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.export-runs, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.export-runs, godot_4-mono.tests.unwrapped.sdk-override.export-runs, godot_4_7-mono.tests.unwrapped.sdk-override.export-runs)
- godot-mono.tests.export-runs (godotPackages.godot-mono.tests.export-runs, godotPackages_4.godot-mono.tests.export-runs, godotPackages_4_7.godot-mono.tests.export-runs, godot_4-mono.tests.export-runs, godot_4_7-mono.tests.export-runs)
- godot-mono.tests.unwrapped.export-bin-runs (godotPackages.godot-mono.tests.unwrapped.export-bin-runs, godotPackages_4.godot-mono.tests.unwrapped.export-bin-runs, godotPackages_4_7.godot-mono.tests.unwrapped.export-bin-runs, godot_4-mono.tests.unwrapped.export-bin-runs, godot_4_7-mono.tests.unwrapped.export-bin-runs)
- godot-mono.tests.sdk-override.version (godotPackages.godot-mono.tests.sdk-override.version, godotPackages_4.godot-mono.tests.sdk-override.version, godotPackages_4_7.godot-mono.tests.sdk-override.version, godot_4-mono.tests.sdk-override.version, godot_4_7-mono.tests.sdk-override.version)
- godot-mono.tests.sdk-override.export-bin-runs (godotPackages_4.godot-mono.tests.sdk-override.export-bin-runs, godotPackages.godot-mono.tests.sdk-override.export-bin-runs, godotPackages_4_7.godot-mono.tests.sdk-override.export-bin-runs, godot_4-mono.tests.sdk-override.export-bin-runs, godot_4_7-mono.tests.sdk-override.export-bin-runs)
- godot.tests.version (godotPackages.godot.tests.version, godotPackages_4.godot.tests.version, godotPackages_4_7.godot.tests.version, godot_4.tests.version, godot_4_7.tests.version)
- godot-mono.tests.unwrapped.version (godot-mono.tests.unwrapped.sdk-override.version, godotPackages.godot-mono.tests.unwrapped.sdk-override.version, godotPackages_4_7.godot-mono.tests.unwrapped.version, godotPackages.godot-mono.tests.unwrapped.version, godotPackages_4.godot-mono.tests.unwrapped.version, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.version, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.version, godot_4-mono.tests.unwrapped.sdk-override.version, godot_4-mono.tests.unwrapped.version, godot_4_7-mono.tests.unwrapped.sdk-override.version, godot_4_7-mono.tests.unwrapped.version)
- godot-mono.tests.sdk-override.export-runs (godot_4-mono.tests.sdk-override.export-runs, godotPackages_4_7.godot-mono.tests.sdk-override.export-runs, godotPackages.godot-mono.tests.sdk-override.export-runs, godotPackages_4.godot-mono.tests.sdk-override.export-runs, godot_4_7-mono.tests.sdk-override.export-runs)
- godot-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godot_4_7-mono.tests.unwrapped.sdk-override.export-bin-runs, godot_4-mono.tests.unwrapped.sdk-override.export-bin-runs)

  ✅ 6 packages built:

- find-billy
- godot (godotPackages.godot, godotPackages_4.godot, godotPackages_4_7.godot, godot_4, godot_4_7)
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godotPackages.export-template (godotPackages_4.export-template, godotPackages_4_7.export-template)
- godotPackages.export-template-mono (godotPackages_4.export-template-mono, godotPackages_4_7.export-template-mono)
- material-maker
