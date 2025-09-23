From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashmq: 1.23.0 -> 1.23.1
Date: Tue, 23 Sep 2025 13:02:41 +0000
Message-ID: <445533.r3257909356@nixpkgs.nixlore.dev>
In-Reply-To: <445533@nixpkgs.nixlore.dev>
References: <445533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445533#pullrequestreview-3257909356
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM https://www.flashmq.org/2025/09/23/flashmq-1-23-1-released/

> Contains one bug fix:
> 
>  * Fix reporting max QoS of 2 in MQTT 5 CONNACK packet. Only 0 or 1 is allowed by the standard.

Reviewed-by: sikmir <sikmir@users.noreply.github.com>
