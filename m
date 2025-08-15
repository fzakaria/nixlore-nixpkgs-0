From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scuba: 2.14.0 -> 2.14.1
Date: Fri, 15 Aug 2025 05:10:48 +0000
Message-ID: <429925.c3190631918@nixpkgs.nixlore.dev>
In-Reply-To: <429925@nixpkgs.nixlore.dev>
References: <429925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429925#issuecomment-3190631918
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin build failure needs investigation

This appears to be broken in 2.14.0 as well. I didn't notice the failure in the initial push of the package because I don't have a darwin machine to test on at the moment. I'll investigate with upstream and either fix the issue on darwin or mark this package as a linux only package. Thanks
