From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberia: init at 0.2.8
Date: Thu, 30 Apr 2026 16:27:21 +0000
Message-ID: <515090.c4354244756@nixpkgs.nixlore.dev>
In-Reply-To: <515090@nixpkgs.nixlore.dev>
References: <515090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515090#issuecomment-4354244756
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the report above shows, Darwin builds sadly wont work because the secret management implementation cant compile on  Darwin. I will make this package Linux only because of that.
