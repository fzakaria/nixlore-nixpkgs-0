From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat: incorrect hash
Date: Fri, 26 Dec 2025 03:15:56 +0000
Message-ID: <472412.c3691990172@nixpkgs.nixlore.dev>
In-Reply-To: <472412@nixpkgs.nixlore.dev>
References: <472412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472412#issuecomment-3691990172
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that the files have changed on Wayback Machine is exactly why we shouldn't just update the hash.  Otherwise we are blindly following Wayback Machine and are vulnerable to supply chain attacks.
