From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Mon, 01 Dec 2025 11:22:34 +0000
Message-ID: <455889.c3595998396@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3595998396
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess one thing I could try is applying most of the _55 entire patches_ that Proxmox does

@numinit Does Proxmox track these patches somewhere instead of just collecting them as `.patch` files in a folder, e.g. to track upstream status?


> It's for nearly the same version.

Note though that I have Ceph 20 already in the pipeline (see https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3561558113)
