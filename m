From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Mon, 01 Dec 2025 18:38:03 +0000
Message-ID: <455889.c3598262801@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3598262801
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this becomes imperative again since ceph is broken on master (this time due to some python deps).

So, guess it's not imperative anymore and we can go to 20?

Edit: the branch with passing tests using Proxmox patches, in case it's useful: https://github.com/numinit/nixpkgs/tree/ceph-python3.12-proxmox
