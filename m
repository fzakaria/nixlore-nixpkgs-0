From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: 53.16 -> 53.17
Date: Fri, 13 Nov 2026 06:15:05 +0000
Message-ID: <587517.c6845720364@nixpkgs.nixlore.dev>
In-Reply-To: <587517@nixpkgs.nixlore.dev>
References: <587517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587517#issuecomment-6845720364
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 587517`
Commit: [`ee7f6dad79d39b3e7daf1fcfe077dc26e72eb859`](https://github.com/NixOS/nixpkgs/commit/ee7f6dad79d39b3e7daf1fcfe077dc26e72eb859) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee7f6dad79d39b3e7daf1fcfe077dc26e72eb859..pull/587517/head))
Merge: [`8b793eaeb29cc635e3cfee4a79acb69dc7faebfa`](https://github.com/NixOS/nixpkgs/commit/8b793eaeb29cc635e3cfee4a79acb69dc7faebfa)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/43375508235/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- dwarf-fortress-packages.dwarf-fortress_53_16
:x: 2 packages failed to build:

- dfhack (dwarf-fortress-full)
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
:white_check_mark: 2 packages built:

- dwarf-fortress (dwarf-fortress-packages.dwarf-fortress, dwarf-fortress-packages.dwarf-fortress_53_17)
- dwarf-fortress-packages.dwarf-fortress-original

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
