Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12375.1796869209438322901
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NXH85zc0;
 spf=pass (domain: gmail.com, ip: 209.85.219.52, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-91e7fc8265aso18364966d6.0
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869208; x=1797474008; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVchPK7w95Ld00CDW1aKYaZ3kX0gYMetfAyPGIVY/Lc=;
        b=NXH85zc03kKkGEZzWWWx+UhgQDWuWmBiaR5M8+YdIZIkBDImHvJ9Fz3b2amgAL94as
         YV43OxVWiMQZIVOpw/2Vaft3uVPXxoUKNzy0Z0Kus/ylyp5fZyMsm7XcS0S8gXd+af/K
         UdNQHSj4oImkQTUaKOuo84f0OA5BJ6Wqp+BzD1AJ/b2fbeg32re8W1ldtRmVodsQI0Ne
         7FDoNVjBfaFRpZoMUf6MD8GPPfbCn1upJm3Y/Txts1+6DEmF9oyaZMZKcZTgZIbeWmG/
         x+TWOWONSYqSjWUurs7rqKmJgWVJysLa3bMVKS4yPoownb0u1PLqMKkA1vSNEs9Ufds3
         VI7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869208; x=1797474008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WVchPK7w95Ld00CDW1aKYaZ3kX0gYMetfAyPGIVY/Lc=;
        b=0Gwcoi+E1LY3Y27p3qFglebLidglljn+UC8K1g3khrD1VqBMJNDe9yde4CmuEO0PLE
         pSrZJA2fmZ9qMoN13dpYGxE3KEoJmDdlbbKz0BhDqLDEkUWjeDNo9SiG3HRas9aqJQCD
         zlxqNbivnobz86/AaljHnw6AWkn/9TdzKjKfmFz+kcb19HUt/4xZuVQ5iLTb0Tn0DAUK
         uLIkHOD02hKb1IBCnhGC6eTqOoqXu9UvnZcqdLq0yNbUR7JxdjBfbqnltb27kXcIN6mB
         yJDr+I6yAWs6WY9nmnN7+Asj4Qly5m7wrvc+SiMo/VcssRN1Sa5JLFem2/XZIOmXvKjA
         221Q==
X-Gm-Message-State: APuU4Z+v2gUq9kjdS0Rgr3ToH4An30FpXQ9+bm07SMbVXO9nOcvanMtk
	JvN5ExDh/KIO8DjwgtGJnxuivYX8ih/eIEliSQWueF8UE+uV26JSyP6jT/bMoA==
X-Gm-Gg: AZFdTZfAoxlXBxjlo5r3A4GDfh9bFYtifh48jkI5HrpoR0RlL5lZKycmRESxbgX++NM
	l9nZzeh3T+98D/kEx+MQjXw3H+dFKkn+kiU10yoLND294x9DT5n9ceXcbPi0C/3JdMGHRmV3GwD
	Jds+F62R4Ny0x2MWAi8mCTU6PJZImcYxlpmcZ2HGS+wsSK+0XYcK+EbJn6NnqPtMePHTAW2a5jZ
	jNlByNliwUM3dnravlVuRF3yYo7YXHN+WsnQxGV6Xytw7Cs3q9DBRqzp7hYYknBHeNdf/37b1+W
	+LFxOSNckwbYkfB/NJIxB/N6KvP+LCLbo9sM2Tay9ggGpsZ9UMgQ6M+VdpgrI+ki8/em7NVIrNw
	uqbuHJnwJzGqrEyz3e++BVivXgQLlqE3AZ3wPY+iVTcnOdIwi6pEN2iUv11Ku7OwT33CX5TlcEI
	ThuiWCDzhk7tQrzQ4vt16MeC0eUU4X5z/vCKwF6AKhZPcX+/0bds4QTBa7Z60wpc5gjCg8hm4r2
	XFQPLLmYNhMa4te11eSpLj1R138wdQH9Uy2MofMncQ/sLawiCJmEKtSxdc6+awhZ6eHFtzUOvBR
	ZPp4FCTjm27p0UejXjDfzSgZMHnQqrO/eIthEbqPdpvQXTei5x9G+nJe1uP7x+IK7J93pj3bLXm
	9hHbjQyH53EAmAQ0eWG9k9YQ8JDoYfqlf
X-Received: by 2002:a05:620a:4083:b0:949:5e26:e927 with SMTP id af79cd13be357-94ac2e6c889mr875965885a.73.1796869208312;
        Wed, 09 Dec 2026 18:20:08 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.06
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:07 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 00/18] docs: highlight code blocks as BitBake by default
Date: Wed,  9 Dec 2026 21:19:36 -0500
Message-ID: <20261210021957.659483-1-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10934
Content-Type: text/plain; charset="utf-8"

This makes BitBake the default highlight language for the manuals, as
decided in [1], so most of their code is highlighted as what it is and
only the blocks that are something else need to say so.

The blocks that are not BitBake get their language first, so every
commit builds clean under -W on its own:

  - two small fixes that let a few examples take a language: a prompt
    on commands shown without one, and the trailing commas off two JSON
    excerpts
  - a patch per manual, giving every block that is not BitBake an
    explicit language
  - a patch showing as text the few BitBake examples the Pygments
    BitBake lexer misreads, each with a comment saying why
  - a patch removing the file-wide ".. highlight::" directives, kept
    separate as asked
  - a patch setting highlight_language in conf.py
  - a patch writing the rule down in standards.md

changes in v2:
- use the lexers suggested in review: kconfig, systemd, pycon, dot,
  json, and shell, with ini for the yum .repo block, where toml reports
  errors
- apply the same choices to other blocks of the same kinds, and give an
  existing lexer to a few more blocks it reads better
- add the prompt and JSON fixes those need
- link the Pygments lexer list in standards.md and show a literal block
- rebase on master-next

[1] https://lore.kernel.org/r/DL309JI7KO5S.31U2Y9LIHSH9Q@bootlin.com

Trevor Woerner (18):
  docs: show the prompt on commands that lack one
  test-manual/understand-autobuilder.rst: drop trailing JSON commas
  brief-yoctoprojectqs: state the language of the blocks that are not
    BitBake
  bsp-manual: state the language of the blocks that are not BitBake
  contributor-guide: state the language of the blocks that are not
    BitBake
  dev-manual: state the language of the blocks that are not BitBake
  kernel-dev: state the language of the blocks that are not BitBake
  migration-guides: state the language of the blocks that are not
    BitBake
  overview-manual: state the language of the blocks that are not BitBake
  profile-manual: state the language of the blocks that are not BitBake
  ref-manual: state the language of the blocks that are not BitBake
  security-manual: state the language of the blocks that are not BitBake
  test-manual: state the language of the blocks that are not BitBake
  toaster-manual: state the language of the blocks that are not BitBake
  docs: show the examples the BitBake lexer misreads as text
  docs: drop the file-wide highlight directives
  conf.py: default the highlight language to bitbake
  standards: describe how a code block states its language

 documentation/brief-yoctoprojectqs/index.rst  |   8 +-
 documentation/bsp-manual/bsp.rst              |  80 +++-
 documentation/conf.py                         |   3 +
 .../ai-assisted-contribution-policy.rst       |   8 +-
 .../contributor-guide/recipe-style-guide.rst  |  24 +-
 .../contributor-guide/submit-changes.rst      | 144 +++++--
 documentation/dev-manual/bblock.rst           |  36 +-
 documentation/dev-manual/bmaptool.rst         |  24 +-
 documentation/dev-manual/build-quality.rst    |  16 +-
 documentation/dev-manual/building.rst         |  32 +-
 .../dev-manual/creating-fragments.rst         |  16 +-
 ...ustom-template-configuration-directory.rst |  12 +-
 documentation/dev-manual/debugging.rst        | 176 ++++++--
 .../dev-manual/development-shell.rst          |   8 +-
 documentation/dev-manual/devtool.rst          | 148 +++++--
 documentation/dev-manual/disk-space.rst       |   8 +-
 .../efficiently-fetching-sources.rst          |   4 +-
 .../dev-manual/error-reporting-tool.rst       |   8 +-
 .../dev-manual/gobject-introspection.rst      |   4 +-
 documentation/dev-manual/hashequivserver.rst  |   8 +-
 documentation/dev-manual/layers.rst           |  52 ++-
 documentation/dev-manual/libraries.rst        |   8 +-
 .../dev-manual/limiting-resources.rst         |   8 +-
 documentation/dev-manual/multiconfig.rst      |  20 +-
 documentation/dev-manual/new-machine.rst      |   4 +-
 documentation/dev-manual/new-recipe.rst       |  36 +-
 documentation/dev-manual/packages.rst         |  62 ++-
 .../dev-manual/prebuilt-libraries.rst         |   4 +-
 .../dev-manual/python-development-shell.rst   |   4 +-
 documentation/dev-manual/qemu.rst             |  56 ++-
 documentation/dev-manual/quilt.rst            |  16 +-
 .../dev-manual/sstate-mirrors-setup.rst       |   4 +-
 documentation/dev-manual/start.rst            |  24 +-
 .../dev-manual/temporary-source-code.rst      |  12 +-
 .../dev-manual/upgrading-recipes.rst          |  76 +++-
 documentation/dev-manual/wayland.rst          |   8 +-
 documentation/dev-manual/x32-psabi.rst        |   4 +-
 documentation/kernel-dev/advanced.rst         |  74 +++-
 documentation/kernel-dev/common.rst           | 206 +++++++---
 documentation/kernel-dev/concepts-appx.rst    |   8 +-
 documentation/kernel-dev/maint-appx.rst       |  20 +-
 .../migration-guides/migration-1.3.rst        |   4 +-
 .../migration-guides/migration-1.4.rst        |   8 +-
 .../migration-guides/migration-1.7.rst        |   4 +-
 .../migration-guides/migration-2.0.rst        |   4 +-
 .../migration-guides/migration-2.1.rst        |   8 +-
 .../migration-guides/migration-2.2.rst        |  16 +-
 .../migration-guides/migration-2.3.rst        |   8 +-
 .../migration-guides/migration-2.5.rst        |   8 +-
 .../migration-guides/migration-2.6.rst        |   8 +-
 .../migration-guides/migration-3.4.rst        |   4 +-
 .../migration-guides/migration-4.0.rst        |   8 +-
 .../migration-guides/migration-4.1.rst        |   8 +-
 .../migration-guides/migration-5.2.rst        |  12 +-
 .../migration-guides/migration-5.3.rst        |  24 +-
 .../migration-guides/migration-6.0.rst        |  22 +-
 .../migration-guides/migration-6.1.rst        |   8 +-
 .../migration-guides/release-notes-4.2.rst    |   4 +-
 .../migration-guides/release-notes-5.1.rst    |   4 +-
 .../migration-guides/release-notes-5.3.rst    |  16 +-
 documentation/overview-manual/concepts.rst    |  48 ++-
 .../development-environment.rst               |   8 +-
 documentation/profile-manual/intro.rst        |   8 +-
 documentation/profile-manual/usage.rst        | 387 +++++++++++++-----
 documentation/ref-manual/classes.rst          |  78 +++-
 .../ref-manual/devtool-reference.rst          |  80 +++-
 documentation/ref-manual/faq.rst              |  20 +-
 documentation/ref-manual/features.rst         |   4 +-
 documentation/ref-manual/fragments.rst        |  32 +-
 documentation/ref-manual/images.rst           |   4 +-
 documentation/ref-manual/qa-checks.rst        |  24 +-
 documentation/ref-manual/structure.rst        |  28 +-
 .../ref-manual/system-requirements.rst        |  64 ++-
 documentation/ref-manual/tasks.rst            |  44 +-
 documentation/ref-manual/terms.rst            |  16 +-
 .../ubuntu-debian-host-packages-nodocs.rst    |  16 +-
 documentation/ref-manual/variables.rst        | 180 ++++++--
 .../security-manual/vulnerabilities.rst       |  12 +-
 documentation/standards.md                    |  32 ++
 documentation/test-manual/intro.rst           |  72 +++-
 documentation/test-manual/ptest.rst           |  12 +-
 .../test-manual/reproducible-builds.rst       |   4 +-
 documentation/test-manual/runtime-testing.rst |  36 +-
 .../test-manual/understand-autobuilder.rst    |  24 +-
 documentation/toaster-manual/reference.rst    |  26 +-
 .../toaster-manual/setup-and-use.rst          | 136 ++++--
 documentation/toaster-manual/start.rst        |  18 +-
 87 files changed, 2293 insertions(+), 771 deletions(-)

-- 
2.50.0.173.g8b6f19ccfc3a

