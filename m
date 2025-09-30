From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ceph with Python 3.12; move to pkgs/by-name
Date: Tue, 30 Sep 2025 22:12:26 +0000
Message-ID: <443671.c3353958844@nixpkgs.nixlore.dev>
In-Reply-To: <443671@nixpkgs.nixlore.dev>
References: <443671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443671#issuecomment-3353958844
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djds I don't quite understand if/how it addresses the PyO3 issue (https://github.com/NixOS/nixpkgs/issues/380823).

Doesn't that need https://github.com/ceph/ceph/pull/62951 which is not in an upstream Ceph release?
