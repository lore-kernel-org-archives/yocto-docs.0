Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12790.1798040170585271007
 for <docs@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 07:36:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Us69zyOK;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D23DE4E41A8C;
	Wed, 23 Dec 2026 15:36:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A1F86608A6;
	Wed, 23 Dec 2026 15:36:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3E69D103C1A89;
	Wed, 23 Dec 2026 16:36:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798040164; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=KHB6LVj6O4tANo66sIylABh40EigfwYJfm0ew0ufhss=;
	b=Us69zyOKVUkRpd8VD2FhuRtrCKP6QB6mk8Va6iNxeA40kzR3Cx7EJirVMJZw7dBdFg0h/k
	MH5xD97/wlSLvVpnrXwvzEvMUJcRVl/MCt4f4P98hqegTRzAacQDrgy+4ji45xKztdmwvT
	+adJ1nBQAhMz9nDp00c0XbgxOFqCwbTdZa+p1NnU+HB9TbfVoSnz5ZTty5GNAu0SD7hjPY
	8YFZ9o1a5CYTHGh+fR1XCNXKsy88KlFr9eePapwg9NffhYlhWGO2+cLReebH6d/h1ZJkbG
	mo3SPwRFom3cTFU5lCd/SW3ayCS1/1Vs7PA3duAN3wBSy2uLqzGv2WjhYKt8rw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 16:36:02 +0100
Message-Id: <DNS81JLT4P1X.21COZKO3PBR7J@bootlin.com>
Cc: <docs@lists.yoctoproject.org>, "Yoann Congal" <yoann.congal@smile.fr>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
Subject: [blacksail] Pull request
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:36:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10995

The following changes since commit 96efc50b1ebe0fe4517f67a732a822277080a38e=
:

  ref-manual/variables.rst: SRC_URI: fix intro phrases to bullet points (20=
26-12-15 10:10:29 +0100)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs blacksail-next

for you to fetch changes up to 32a850a4a46d0847956321e95115b2668c6700d7:

  ref-manual: classes: remove sdl bbclass (2026-12-23 15:39:31 +0100)

----------------------------------------------------------------
Lee Chee Yang (1):
      migration-guide: add release notes for 5.0.22

Maxin B. John (4):
      release-notes-5.1: refer to the PR service instead of prserv
      ref-manual: classes: remove prserv bbclass
      ref-manual: classes: remove gzipnative bbclass
      ref-manual: classes: remove sdl bbclass

 documentation/migration-guides/release-5.0.rst     |    1 +
 .../migration-guides/release-notes-5.0.22.rst      | 1257 ++++++++++++++++=
++++
 .../migration-guides/release-notes-5.1.rst         |    5 +-
 documentation/ref-manual/classes.rst               |   32 -
 4 files changed, 1261 insertions(+), 34 deletions(-)
 create mode 100644 documentation/migration-guides/release-notes-5.0.22.rst
