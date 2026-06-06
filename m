From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.{podman,oci-containers}: use docker 29
Date: Sat, 06 Jun 2026 10:08:03 +0000
Message-ID: <527284.c4638209437@nixpkgs.nixlore.dev>
In-Reply-To: <527284@nixpkgs.nixlore.dev>
References: <527284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527284#issuecomment-4638209437
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't enough to make 25.11 work by default. 25.11 still defaults to `docker_28` for `docker`.
