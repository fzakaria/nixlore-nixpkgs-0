From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Mon, 30 Mar 2026 19:53:53 +0000
Message-ID: <504471.c4157765695@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4157765695
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really feels like someone searching for a problem - whether that's true or not, I can't know, nor does it matter.

Do we need to remove all gpl3 libraries in nixpkgs because someone might accidentally include one as a dependency for a gpl2 package? Are all crypto libraries less popular than OpenSSL a problem since they increase the "exposed attack surface"?
