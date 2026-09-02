From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: fix SNMP build using public GOPROXY
Date: Wed, 02 Sep 2026 18:49:49 +0000
Message-ID: <559221.c5514666641@nixpkgs.nixlore.dev>
In-Reply-To: <559221@nixpkgs.nixlore.dev>
References: <559221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559221#issuecomment-5514666641
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixpkgs-review` locally, the `netdata` build logs have the previously failing step. The `netdataCloud` build (unfree allowed) does not have the step in the logs. :thinking:
