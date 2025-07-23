From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: fix build, enable most tests
Date: Wed, 23 Jul 2025 16:57:29 +0000
Message-ID: <427800.rc2226170277@nixpkgs.nixlore.dev>
In-Reply-To: <427800@nixpkgs.nixlore.dev>
References: <427800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427800#discussion_r2226170277
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/0003-tests-replace-libgl-runtime-lookup-with-build-time-l.patch b/pkgs/development/python-modules/imageio/0003-tests-replace-libgl-runtime-lookup-with-build-time-l.patch

Did this patch actually change from `libgl-path.patch`? If not, why rewrite it entirely?
