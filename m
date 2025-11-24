From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 25.2.6 -> 25.3.0
Date: Mon, 24 Nov 2025 10:46:24 +0000
Message-ID: <461866.c3570093163@nixpkgs.nixlore.dev>
In-Reply-To: <461866@nixpkgs.nixlore.dev>
References: <461866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461866#issuecomment-3570093163
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause on Asahi / Crocus / Freedreno is well identified and documented. It's commit https://gitlab.freedesktop.org/mesa/mesa/-/commit/b3133e250e1c40496d98c4ba52386b7ae423d194 / merge request https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/36296.
