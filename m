From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] qtwebengine: 6.11.2 -> 6.140.0
Date: Thu, 19 Nov 2026 15:02:15 +0000
Message-ID: <589789.c7012898639@nixpkgs.nixlore.dev>
In-Reply-To: <589789@nixpkgs.nixlore.dev>
References: <589789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589789#issuecomment-7012898639
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, I can try to backport the specific qtwebengine-chromium patches that distrust the certificates, but I think it wouldn't hurt to upgrade it: there are probably more vulnerability.
