From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: 3.6.7 -> 3.6.8
Date: Sun, 15 Feb 2026 14:01:11 +0000
Message-ID: <490500.c3904511912@nixpkgs.nixlore.dev>
In-Reply-To: <490500@nixpkgs.nixlore.dev>
References: <490500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490500#issuecomment-3904511912
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses 2 moderate security issues, backporting: https://github.com/etcd-io/etcd/pull/21037

@superherointj anything you reckon I need to do here? Not sure because the tests seem to be covering most things I can do manually anyways?
