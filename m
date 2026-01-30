From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 5.13.1 -> 6.0.4
Date: Fri, 30 Jan 2026 13:01:14 +0000
Message-ID: <476180.c3823638687@nixpkgs.nixlore.dev>
In-Reply-To: <476180@nixpkgs.nixlore.dev>
References: <476180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476180#issuecomment-3823638687
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-linux` CI build failure is caused by `electron` long build times being too long for ofborg.
