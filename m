From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Tue, 18 Nov 2025 23:52:54 +0000
Message-ID: <458083.c3549932551@nixpkgs.nixlore.dev>
In-Reply-To: <458083@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#issuecomment-3549932551
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem is that tuxguitar mavendeps calculated hash of swt and it needs update every time swt is rebuilt
