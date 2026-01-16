From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 258.3 -> 259
Date: Fri, 16 Jan 2026 07:59:31 +0000
Message-ID: <472008.c3758648317@nixpkgs.nixlore.dev>
In-Reply-To: <472008@nixpkgs.nixlore.dev>
References: <472008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472008#issuecomment-3758648317
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per [NEWS](https://github.com/systemd/systemd/blob/51190631968f2a69acf5da3e3412b003805538f2/NEWS#L314), we should be able to drop the libcap dependency here.
