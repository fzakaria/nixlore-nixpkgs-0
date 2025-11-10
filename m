From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: pass destination and make it overridable; restructure with `stdenvNoCC.mkDerivation`
Date: Mon, 10 Nov 2025 16:20:49 +0000
Message-ID: <458888.c3512663500@nixpkgs.nixlore.dev>
In-Reply-To: <458888@nixpkgs.nixlore.dev>
References: <458888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458888#issuecomment-3512663500
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458888 --package-regex tests\.trivial-builders.write*`
Commit: `55dbe88dee517d987382203883f10a34c24abdea`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- tests.trivial-builders.writeCBin
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeScriptBin
- tests.trivial-builders.writeShellScript
- tests.trivial-builders.writeShellScriptBin
- tests.trivial-builders.writeStringReferencesToFile
- tests.trivial-builders.writeTextFile.different-exe-name
- tests.trivial-builders.writeTextFile.weird-name
