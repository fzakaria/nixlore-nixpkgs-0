From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable strictDeps and structuredAttrs
Date: Mon, 07 Dec 2026 10:14:03 +0000
Message-ID: <597416.c7478775490@nixpkgs.nixlore.dev>
In-Reply-To: <597416@nixpkgs.nixlore.dev>
References: <597416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597416#issuecomment-7478775490
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built them on x86_64-linux at e5b6db6, all pass: zfs_2_3.tests.series_2_3, zfs_2_4.tests.series_2_4, and the installer test (zfs_2_3.tests.installer and zfs_2_4.tests.installer are the same derivation, installer-zfs-root).  Log: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47765458363
