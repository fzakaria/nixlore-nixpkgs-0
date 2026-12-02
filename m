From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_25: bump docker-containerd version
Date: Wed, 02 Dec 2026 09:23:44 +0000
Message-ID: <593071.c7340825831@nixpkgs.nixlore.dev>
In-Reply-To: <593071@nixpkgs.nixlore.dev>
References: <593071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593071#issuecomment-7340825831
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I created [moby/moby#54300](https://github.com/moby/moby/pull/54300) to bump the containerd version in upstream, let's see if anyone bites.

It's been merged, thanks for the work. With that, I updated my commits to bump to 1.7.36. As noted in [this comment](https://github.com/moby/moby/pull/54300#discussion_r4721939417), Docker 25 will reach EOL [in two days](https://endoflife.date/docker-engine) at the time of writing. I'd hence like for this to be merged quickly, even though we've just been waiting for my commit, sorry about that.
