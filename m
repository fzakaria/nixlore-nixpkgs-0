From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Fri, 13 Nov 2026 17:03:48 +0000
Message-ID: <587762.c6859599639@nixpkgs.nixlore.dev>
In-Reply-To: <587762@nixpkgs.nixlore.dev>
References: <587762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587762#issuecomment-6859599639
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · ab340aae5240668f7d4c9eb2a6e62b5a84271128 → b1f4f00d102ed8e80e19aa19602ed950ed29cac7

Expand this for a reproducible command.
```sh
npb --base ab340aae5240668f7d4c9eb2a6e62b5a84271128 --head b1f4f00d102ed8e80e19aa19602ed950ed29cac7 -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

🚫 → ❌ · 1 package
- `robotframework-tidy`

✅ → ✅ · 12 packages
- `python313Packages.robomachine`
- `python313Packages.robotframework-assertion-engine`
- `python313Packages.robotframework-databaselibrary`
- `python313Packages.robotframework-excellib`
- `python313Packages.robotframework-pythonlibcore`
- `python313Packages.robotframework-requests`
- `python313Packages.robotframework-selenium2library`
- `python313Packages.robotframework-seleniumlibrary`
- `python313Packages.robotframework-sshlibrary`
- `python313Packages.robotframework`
- `python313Packages.robotstatuschecker`
- `python313Packages.robotsuite`

🚫 → ✅ · 11 packages
- `python314Packages.robomachine`
- `python314Packages.robotframework-assertion-engine`
- `python314Packages.robotframework-databaselibrary`
- `python314Packages.robotframework-excellib`
- `python314Packages.robotframework-pythonlibcore`
- `python314Packages.robotframework-requests`
- `python314Packages.robotframework-selenium2library`
- `python314Packages.robotframework-seleniumlibrary`
- `python314Packages.robotframework-sshlibrary`
- `python314Packages.robotstatuschecker`
- `python314Packages.robotsuite`

❌ → ✅ · 1 package
- `python314Packages.robotframework`
