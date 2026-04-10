From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_ipmicfg_=E2=86=92_saa?=
Date: Fri, 10 Apr 2026 19:15:12 +0000
Message-ID: <508718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508718
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Package name

ipmicfg

### Upstream version

saa 1.5.0

### Nixpkgs version

ipmicfg 1.34.0

### Changelog

_No response_

### Additional context

ipmicfg, sum, and smcipmitool got superseded by saa.

> The SAA Migration Guide assists users in transitioning from SUM, SMCIPMITOOL, and IPMICFG to SAA. It highlights command output differences between SUM 2.14.0 and SAA 1.0.0/1.1.0 and provides mapping rules for converting SMCIPMITOOL and IPMICFG commands to SAA equivalents.

> The SuperServer Automation Assistant (SAA) is designed to manage Supermicro systems. It helps IT administrators to easily manage the firmware image update and configuration update on the firmware of a system, including BIOS/BMC/CMM/ PSU/BBP/RAID/Aoc NIC/GPU/switch/AIP/SCP. In addition, system checks as well as event log management are also supported.

See: https://www.supermicro.com/en/support/resources/downloadcenter/smsdownload?category=SAA

Direct download link for current (1.5.0) linux version:
* x86_64: https://www.supermicro.com/Bios/sw_download/1072/saa_1.5.0_Linux_x86_64_20260210.tar.gz
* ARM64: https://www.supermicro.com/Bios/sw_download/1075/saa_1.5.0_Linux_arm64_20260210.tar.gz

### Notify maintainers

@sorki

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508718
