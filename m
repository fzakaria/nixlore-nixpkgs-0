From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Mon, 01 Dec 2025 18:36:53 +0000
Message-ID: <455889.c3598256214@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3598256214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I figure this work is just going to be for 25.11

But ceph was fixed in https://github.com/NixOS/nixpkgs/pull/462435 (https://github.com/NixOS/nixpkgs/pull/466339) and https://github.com/NixOS/nixpkgs/pull/462437.
I don't think moving ceph to Python 3.12 should be backported.
