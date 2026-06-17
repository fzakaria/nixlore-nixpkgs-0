From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: mark as working on kernel 7.1
Date: Wed, 17 Jun 2026 05:01:09 +0000
Message-ID: <531909.c4726206351@nixpkgs.nixlore.dev>
In-Reply-To: <531909@nixpkgs.nixlore.dev>
References: <531909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531909#issuecomment-4726206351
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maintainers: @davidak @JohnRTitor

I agree that this is the job of the maintainers, and it's a mistake on my part.

We could just remove this broken check, as bcachefs is updated quite regularly on Nixpkgs.
Or another approach would be: I should properly increment the version when it comes out.
