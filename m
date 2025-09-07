From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s5: 0.1.15 -> 0.2.0
Date: Sun, 07 Sep 2025 13:19:49 +0000
Message-ID: <440401.r3194444714@nixpkgs.nixlore.dev>
In-Reply-To: <440401@nixpkgs.nixlore.dev>
References: <440401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440401#pullrequestreview-3194444714
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ldflags should be updated to `github.com/mvisonneau/s5/internal/app.Version=v${version}`
