From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sun, 05 Oct 2025 02:33:28 +0000
Message-ID: <431371.c3368692778@nixpkgs.nixlore.dev>
In-Reply-To: <431371@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#issuecomment-3368692778
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24.05 is long unsupported so I'll consider it as a wont-fix.  You should upgrade to a supported release like 25.05.  Keep stateVersion fixed at 24.05 and no breakage should happen.
