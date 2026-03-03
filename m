From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vscode: system-wide policies option
Date: Tue, 03 Mar 2026 12:50:19 +0000
Message-ID: <496195.c3990802212@nixpkgs.nixlore.dev>
In-Reply-To: <496195@nixpkgs.nixlore.dev>
References: <496195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496195#issuecomment-3990802212
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned in the other PR, I think that you will need to bind the policy.json file to vscode. Otherwise, vscode might not see the file.

I don't think that's required because it's valid without it. See if you can verify and let me know
