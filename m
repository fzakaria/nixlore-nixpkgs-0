From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: package abandoned by upstream
Date: Mon, 16 Feb 2026 14:01:39 +0000
Message-ID: <490996.c3908657507@nixpkgs.nixlore.dev>
In-Reply-To: <490996@nixpkgs.nixlore.dev>
References: <490996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-3908657507
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't be allowed to become part of NixOS 26.05 if it is unmaintained upstream. The release notes should mention alternatives (garage, ceph, seaweedfs) and have hints on how to migrate (rclone, ...?) to something else.
