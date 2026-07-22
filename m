From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.YAMLSyck: 1.45 -> 1.47
Date: Wed, 22 Jul 2026 19:31:11 +0000
Message-ID: <544317.c5050561600@nixpkgs.nixlore.dev>
In-Reply-To: <544317@nixpkgs.nixlore.dev>
References: <544317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544317#issuecomment-5050561600
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/269dd2d6c1572d8ebd9008210773387a11b3e484) · fe51cafc23ab7c226b1201d6c17713232bbfafc7 → 8c22e94dcd256ed298b9cdd3f72dfafd5ca6b926

Expand this for a reproducible command.
```sh
npb --base fe51cafc23ab7c226b1201d6c17713232bbfafc7 --head 8c6175f1d9ffb15fb1f5b8db0ba0ecfb78983f0f --patch 8c6175f1d9ffb15fb1f5b8db0ba0ecfb78983f0f...8c22e94dcd256ed298b9cdd3f72dfafd5ca6b926 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ⏩ = didn't try to build
- ❔ = couldn't try to build
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 13 packages (7 unique)
- `perlPackages.BeanstalkClient` = `perl5Packages.BeanstalkClient`
- `perlPackages.CPAN` = `perl5Packages.CPAN`
- `perlPackages.GraphicsColor` = `perl5Packages.GraphicsColor`
- `perlPackages.MooseXStorageFormatJSONpm` = `perl5Packages.MooseXStorageFormatJSONpm`
- `perlPackages.MooseXStorage` = `perl5Packages.MooseXStorage`
- `perlPackages.YAMLSyck` = `perl5Packages.YAMLSyck`
- `shelldap`

### `aarch64-linux`

✅ → ✅ · 13 packages (7 unique)
- `perlPackages.BeanstalkClient` = `perl5Packages.BeanstalkClient`
- `perlPackages.CPAN` = `perl5Packages.CPAN`
- `perlPackages.GraphicsColor` = `perl5Packages.GraphicsColor`
- `perlPackages.MooseXStorageFormatJSONpm` = `perl5Packages.MooseXStorageFormatJSONpm`
- `perlPackages.MooseXStorage` = `perl5Packages.MooseXStorage`
- `perlPackages.YAMLSyck` = `perl5Packages.YAMLSyck`
- `shelldap`

### `aarch64-darwin`

✅ → ✅ · 13 packages (7 unique)
- `perlPackages.BeanstalkClient` = `perl5Packages.BeanstalkClient`
- `perlPackages.CPAN` = `perl5Packages.CPAN`
- `perlPackages.GraphicsColor` = `perl5Packages.GraphicsColor`
- `perlPackages.MooseXStorageFormatJSONpm` = `perl5Packages.MooseXStorageFormatJSONpm`
- `perlPackages.MooseXStorage` = `perl5Packages.MooseXStorage`
- `perlPackages.YAMLSyck` = `perl5Packages.YAMLSyck`
- `shelldap`
