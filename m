From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/incus/virtual-machine: switch to repart image for more customization
Date: Thu, 10 Sep 2026 12:33:12 +0000
Message-ID: <560600.r5167098277@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600#pullrequestreview-5167098277
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree that it seems ready to go. Thanks a lot for taking care of this :)

I don't expect changes to lxc-ci will be necessary but we should obviously observe it quite closely.

https://github.com/lxc/lxc-ci/blob/main/jenkins/jobs/image-nixos.yaml

https://jenkins.linuxcontainers.org/job/image-nixos/

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
