From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix superfluous use of pname
Date: Tue, 09 Sep 2025 00:46:59 +0000
Message-ID: <441345.c3268468016@nixpkgs.nixlore.dev>
In-Reply-To: <441345@nixpkgs.nixlore.dev>
References: <441345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441345#issuecomment-3268468016
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason for the use of the phrase `treewide` when there are many occurrences of this pattern throughout nixpkgs but this only targets 6 files?

The use of that phrase can give the impression that a broad sweeping change has been made when this is actually refined to the scope of a few packages.
