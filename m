From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] linux_7_0: init at 7.0
Date: Fri, 17 Apr 2026 12:10:09 +0000
Message-ID: <509596.c4267850524@nixpkgs.nixlore.dev>
In-Reply-To: <509596@nixpkgs.nixlore.dev>
References: <509596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509596#issuecomment-4267850524
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it because of bcachefs? 

I doubt because while I was testing https://github.com/NixOS/nixpkgs/pull/510522, the tests (which required loading the bcachefs kernel module) built fine.
