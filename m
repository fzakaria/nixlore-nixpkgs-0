From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_3: fix build with cmake 4
Date: Wed, 08 Oct 2025 10:03:08 +0000
Message-ID: <449458.r3314050902@nixpkgs.nixlore.dev>
In-Reply-To: <449458@nixpkgs.nixlore.dev>
References: <449458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449458#pullrequestreview-3314050902
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use patches (or `substituteInPlace --replace-fail`), if possible. See https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3379658679 for more info.
