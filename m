From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: fix build, enable most tests
Date: Thu, 24 Jul 2025 02:17:48 +0000
Message-ID: <427800.rc2227163876@nixpkgs.nixlore.dev>
In-Reply-To: <427800.rc2226288601@nixpkgs.nixlore.dev>
References: <427800@nixpkgs.nixlore.dev> <427800.rc2226288601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427800#discussion_r2227163876
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/0002-tests-mark-more-tests-as-needing-the-internet.patch b/pkgs/development/python-modules/imageio/0002-tests-mark-more-tests-as-needing-the-internet.patch

https://github.com/imageio/imageio/pull/1142

In the meantime I disabled the tests with `disabledTests` rather than a patch.
