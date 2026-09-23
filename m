From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] aws-*: upgrade AWS C libraries to latest versions
Date: Wed, 23 Sep 2026 13:37:36 +0000
Message-ID: <565568.c5795864529@nixpkgs.nixlore.dev>
In-Reply-To: <565568@nixpkgs.nixlore.dev>
References: <565568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565568#issuecomment-5795864529
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns I've been able to reproduce the issue in a NixOS VM using btrfs on both Linux 7.2 and 6.18. Building on ext4 works on both Linux versions.
