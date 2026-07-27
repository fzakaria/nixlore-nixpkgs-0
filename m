From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 3.3.0 -> 3.3.1
Date: Mon, 27 Jul 2026 12:43:50 +0000
Message-ID: <545537.c5091437680@nixpkgs.nixlore.dev>
In-Reply-To: <545537@nixpkgs.nixlore.dev>
References: <545537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545537#issuecomment-5091437680
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 52f703d660668fc0d51de840b87eb47b16f4fbc1 → c2f3da729df4f9a766e98ead73eb86efdd4a5da2\*

Expand this for a reproducible command.
```sh
npb --base 52f703d660668fc0d51de840b87eb47b16f4fbc1 --head c2f3da729df4f9a766e98ead73eb86efdd4a5da2 --patch a016e17772a797c18c4dbd8e7b76fc3570a80f91...79c74b4f32a9e589bc5efbe05d1e80e22b1e9ac0 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 1 package
- `apache-airflow`

❌ → ✅ · 2 packages
- `python313Packages.cadwyn`
- `python314Packages.cadwyn`

### `aarch64-linux`

🚫 → ✅ · 1 package
- `apache-airflow`

❌ → ✅ · 2 packages
- `python313Packages.cadwyn`
- `python314Packages.cadwyn`

### `aarch64-darwin`

🚫 → ✅ · 1 package
- `apache-airflow`

❌ → ✅ · 2 packages
- `python313Packages.cadwyn`
- `python314Packages.cadwyn`
