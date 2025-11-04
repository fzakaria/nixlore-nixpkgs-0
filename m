From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 2.0.64
Date: Tue, 04 Nov 2025 05:54:43 +0000
Message-ID: <456882.c3484029025@nixpkgs.nixlore.dev>
In-Reply-To: <456882@nixpkgs.nixlore.dev>
References: <456882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456882#issuecomment-3484029025
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For aarch64-linux failure, we could:
- Merge this PR now and break aarch64-linux
- Merge this PR later when the link is usable
- Update to 2.0.43 for all platforms except aarch64-linux
