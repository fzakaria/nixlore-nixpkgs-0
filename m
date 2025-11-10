From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencv: update contrib and test data
Date: Mon, 10 Nov 2025 15:29:28 +0000
Message-ID: <459592.c3512407564@nixpkgs.nixlore.dev>
In-Reply-To: <459592@nixpkgs.nixlore.dev>
References: <459592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459592#issuecomment-3512407564
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't get opencv.tests to complete. It will timeout after 7200s due to silent timeout here.

`opencv_test_calib3d --test_threads=8` is still running at 100%CPU after 4h there…
