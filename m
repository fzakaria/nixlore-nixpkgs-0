From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcgm: 4.3.1 -> 4.6.1; prometheus-dcgm-exporter: 4.3.1-4.4.0 -> 4.8.4; nixos/prometheus-exporters: add dcgm
Date: Mon, 28 Sep 2026 07:19:17 +0000
Message-ID: <567739.r5335143165@nixpkgs.nixlore.dev>
In-Reply-To: <567739@nixpkgs.nixlore.dev>
References: <567739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567739#pullrequestreview-5335143165
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (package upgrades) looks good generally. We haven't tested though.
Haven't reviewed the NixOS module as we won't be using or maintaining it.

Also, please drop unneeded LLM comments. Especially ones that are phrased around what the code was previously doing.
