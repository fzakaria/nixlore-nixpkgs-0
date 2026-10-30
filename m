From: "danielcavalli" <danielcavalli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: add containerdConfigTemplateV3 option
Date: Fri, 30 Oct 2026 22:33:23 +0000
Message-ID: <566534.rc4429047695@nixpkgs.nixlore.dev>
In-Reply-To: <566534.rc4415977387@nixpkgs.nixlore.dev>
References: <566534@nixpkgs.nixlore.dev> <566534.rc4415977387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566534#discussion_r4429047695
X-GitHub-Login: danielcavalli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix

I added two simple warnings. The documentations for both k3s and RKE2 already mention that on the top of the config pages, so we should be good.
