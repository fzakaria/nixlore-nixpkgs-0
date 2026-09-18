From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tux-manager: init at 1.0.8
Date: Fri, 18 Sep 2026 14:08:07 +0000
Message-ID: <510611.r5248682788@nixpkgs.nixlore.dev>
In-Reply-To: <510611@nixpkgs.nixlore.dev>
References: <510611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510611#pullrequestreview-5248682788
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails with
```
<stdin>: In function 'main':	
<stdin>:60:6: error: #error makeCWrapper: Unknown argument --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib
```
