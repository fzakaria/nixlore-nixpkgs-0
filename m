From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix compilation for esp-idf framework devices
Date: Tue, 11 Nov 2025 21:06:17 +0000
Message-ID: <451760.c3518727195@nixpkgs.nixlore.dev>
In-Reply-To: <451760@nixpkgs.nixlore.dev>
References: <451760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451760#issuecomment-3518727195
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're not testing coverage in nixpkgs, please revert the migration from pytest-cov-stub to pytest-cov.
