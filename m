From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: add image.repart.imageSize for --size
Date: Sat, 29 Nov 2025 18:22:02 +0000
Message-ID: <463697.c3591850540@nixpkgs.nixlore.dev>
In-Reply-To: <463697@nixpkgs.nixlore.dev>
References: <463697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463697#issuecomment-3591850540
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just out of curiosity: users would then mount one of the fs inside the image and add files to them?

Yes. "Drop a file in a vfat partition" is a workflow that works well for a variety of users and without additional software on most, if not all, desktop platforms.
