From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apachetomcatscanner: Remove urllib3 DEFAULT_CIPHERS to support urllib3 2.x & Fix mainProgram executable
Date: Thu, 29 Jan 2026 18:59:37 +0000
Message-ID: <483857.c3819694059@nixpkgs.nixlore.dev>
In-Reply-To: <483857@nixpkgs.nixlore.dev>
References: <483857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483857#issuecomment-3819694059
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now I understand the change! But urllib3 2.x is the default now, right? So we can just remove the line?

Yes you're right. Just tested and it works. PR updated.
