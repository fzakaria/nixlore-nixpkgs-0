From: "Orbsa" <Orbsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Thu, 03 Sep 2026 02:51:44 +0000
Message-ID: <547255.c5519600298@nixpkgs.nixlore.dev>
In-Reply-To: <547255@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#issuecomment-5519600298
X-GitHub-Login: Orbsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame I updated the pkg to 0.1.6 and managed to patch the auto update from the appimage.
Note: I can't get the "Login from web" flow to save the login cookie/token. It does save if using the "Login with app" flow though. Not sure how I can fix the other one without a brittle patch.
