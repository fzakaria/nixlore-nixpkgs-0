From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_38: remove, electron_38-bin: mark as insecure
Date: Fri, 20 Mar 2026 14:18:14 +0000
Message-ID: <501574.c4098288071@nixpkgs.nixlore.dev>
In-Reply-To: <501574@nixpkgs.nixlore.dev>
References: <501574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501574#issuecomment-4098288071
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default electron shouldn't really be used for anything. At least when package maintainers use the default electron, it's at their own risk of incompatibilities when we bump it.
