From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.12.0 -> 4.13.0
Date: Sun, 01 Feb 2026 19:10:08 +0000
Message-ID: <479136.c3831782644@nixpkgs.nixlore.dev>
In-Reply-To: <479136@nixpkgs.nixlore.dev>
References: <479136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479136#issuecomment-3831782644
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479136 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package opencv.tests --package opencv`
Commit: `b12877ea0dc9171fefae95f49c5262b851dad5c8`

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- opencv
- opencv.cxxdev (opencv.cxxdev.cxxdev, opencv.cxxdev.package_tests)
- opencv.package_tests (opencv.package_tests.cxxdev, opencv.package_tests.package_tests)
- opencv.tests.gst-plugins-bad
- opencv.tests.gst-plugins-bad.dev (opencv.tests.gst-plugins-bad.dev.dev)
- opencv.tests.no-libstdcxx-errors
- opencv.tests.opencv4-tests
- opencv.tests.pythonEnabled
- opencv.tests.pythonEnabled.cxxdev (opencv.tests.pythonEnabled.cxxdev.cxxdev, opencv.tests.pythonEnabled.cxxdev.package_tests)
- opencv.tests.pythonEnabled.package_tests (opencv.tests.pythonEnabled.package_tests.cxxdev, opencv.tests.pythonEnabled.package_tests.package_tests)
- opencv.tests.qimgv
- opencv.tests.withIpp
- opencv.tests.withIpp.cxxdev (opencv.tests.withIpp.cxxdev.cxxdev, opencv.tests.withIpp.cxxdev.package_tests)
- opencv.tests.withIpp.package_tests (opencv.tests.withIpp.package_tests.cxxdev, opencv.tests.withIpp.package_tests.package_tests)
