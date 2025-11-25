From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quictls: remove; nginx/angie: remove quic flavors; haproxy: migrate to openssl
Date: Tue, 25 Nov 2025 12:22:12 +0000
Message-ID: <464333.c3575392628@nixpkgs.nixlore.dev>
In-Reply-To: <464333@nixpkgs.nixlore.dev>
References: <464333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464333#issuecomment-3575392628
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback & yes, this will only work with prefer server ciphers where I'm not sure of unwanted side effects. So lets keep this as is for now and may introduce some more customizability in the future. Also fair point regarding performance :+1:. I just wanted to discuss this. No strong preference.
