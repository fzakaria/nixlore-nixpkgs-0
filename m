From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.{podman,oci-containers}: use docker 29
Date: Sat, 06 Jun 2026 10:10:01 +0000
Message-ID: <527284.c4638213028@nixpkgs.nixlore.dev>
In-Reply-To: <527284@nixpkgs.nixlore.dev>
References: <527284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527284#issuecomment-4638213028
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/pull/526879 is the only correct solution? Or is the policy that it's better to have stable package sets that are marked insecure rather than to update them? I thought security updates allow breaking updates?
