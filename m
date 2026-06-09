From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fuse3
Date: Tue, 09 Jun 2026 08:36:02 +0000
Message-ID: <529717.r4456786930@nixpkgs.nixlore.dev>
In-Reply-To: <529717@nixpkgs.nixlore.dev>
References: <529717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529717#pullrequestreview-4456786930
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me. I'm independently working on an improved Ceph NixOS VM test that exercises multi-node bluestore + ceph kernel + fuse mounts, to get more confidence on such changes, but that isn't fully done yet and shouldn't block this PR.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
