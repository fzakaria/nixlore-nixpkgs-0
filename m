From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringssl: 0.20251002.0 -> 0.20251110.0
Date: Fri, 14 Nov 2025 11:52:17 +0000
Message-ID: <461515.c3532389076@nixpkgs.nixlore.dev>
In-Reply-To: <461515@nixpkgs.nixlore.dev>
References: <461515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461515#issuecomment-3532389076
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

janus-gateway build failure is unrelated: https://hydra.nixos.org/build/313172839/nixlog/2
ustreamer fails because it depends on janus-gateway
