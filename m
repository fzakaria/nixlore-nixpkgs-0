From: "rkuklik" <rkuklik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add support for kanidm unixd config v2
Date: Mon, 05 Jan 2026 21:36:02 +0000
Message-ID: <432765.c3712169604@nixpkgs.nixlore.dev>
In-Reply-To: <432765@nixpkgs.nixlore.dev>
References: <432765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432765#issuecomment-3712169604
X-GitHub-Login: rkuklik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I the [docs](https://kanidm.github.io/kanidm/master/integrations/pam_and_nsswitch.html#nsswitch) say that both `group` and `passwd` should be before `files`.
