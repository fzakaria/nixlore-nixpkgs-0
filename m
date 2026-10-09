From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] low_latency_layer: init at 0.2.0
Date: Fri, 09 Oct 2026 12:09:51 +0000
Message-ID: <523475.c6080591753@nixpkgs.nixlore.dev>
In-Reply-To: <523475@nixpkgs.nixlore.dev>
References: <523475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523475#issuecomment-6080591753
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a discussion in the nixpkgs review requests matrix (several months ago) and @K900 wrote IIRC that he was not in favor of merging a packet that will ultimately be replaced by functionality inside mesa. The new infrastructure should be flexible enough to build reflex on top. I won't delete my branch any time soon, so you can copy it.
