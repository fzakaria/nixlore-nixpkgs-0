From: "Biswa96" <Biswa96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjxl/jpegli: File conflict for 'benchmark_xl'
Date: Sat, 20 Jun 2026 07:37:51 +0000
Message-ID: <533459.c4756876520@nixpkgs.nixlore.dev>
In-Reply-To: <533459@nixpkgs.nixlore.dev>
References: <533459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533459#issuecomment-4756876520
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an upstream commit to rename jpegxl to jpegli, link https://github.com/google/jpegli/commit/650ac0f19ec647cc4fcd856ba1f13c2bf976cc2d. Maybe, those two should not be installed at same time.
