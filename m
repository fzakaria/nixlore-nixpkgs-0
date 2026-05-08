From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: bump syncrepl test sleep timeouts
Date: Fri, 08 May 2026 16:06:36 +0000
Message-ID: <513765.c4407891555@nixpkgs.nixlore.dev>
In-Reply-To: <513765@nixpkgs.nixlore.dev>
References: <513765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513765#issuecomment-4407891555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping time outs for flaky tests just makes the flakiness less likely to happen but does not fix the issue. #515956 or #516445 are a better fix IMO
