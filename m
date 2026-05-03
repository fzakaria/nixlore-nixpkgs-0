From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Sun, 03 May 2026 08:50:51 +0000
Message-ID: <515997.c4365792764@nixpkgs.nixlore.dev>
In-Reply-To: <515997@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#issuecomment-4365792764
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtwebengine being broken on Darwin is a fairly significant deal, and it is not on the release critical package list, and it is _fixing a build_, which means it can't possibly be a regression.
