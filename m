From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Sun, 20 Jul 2025 16:17:48 +0000
Message-ID: <426285.c3094628643@nixpkgs.nixlore.dev>
In-Reply-To: <426285@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#issuecomment-3094628643
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got segfault while trying to open a markdown file using idea-community-bin. 
[java_error_in_idea_1707817.log](https://github.com/user-attachments/files/21335916/java_error_in_idea_1707817.log)


This might be related: https://youtrack.jetbrains.com/issue/JBR-8199/PyCharm-Crashes-with-2024.3.2 and https://youtrack.jetbrains.com/issue/JBR-5948/Intellij-crash-at-C-libstdc.so.60xd2194-stdcodecvtutf8utf16basechar16tdounshift
