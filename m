From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.8.20 -> 0.4.8.21
Date: Thu, 20 Nov 2025 11:57:44 +0000
Message-ID: <462970.c3557627424@nixpkgs.nixlore.dev>
In-Reply-To: <462970@nixpkgs.nixlore.dev>
References: <462970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462970#issuecomment-3557627424
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Opened that since this is a medium-severity remote crash and DoS fix that should reach stable

Besides, the directory authorities no longer recommend relays using versions older than this, metrics.torproject.org now shows a red warning above every such relay.

https://github.com/user-attachments/assets/5f51ed33-1b23-4444-9cb7-38ed571ba7d9
