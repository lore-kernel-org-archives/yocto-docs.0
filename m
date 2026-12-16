Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10900.1797429287578903628
 for <docs@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 05:54:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=mfY+Vuy8;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AF086C0728F;
	Wed, 16 Dec 2026 13:55:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8474860887;
	Wed, 16 Dec 2026 13:54:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D2266103C11F1;
	Wed, 16 Dec 2026 14:54:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429280; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hOHxplfmn0zhr0BsrHGaA/cwnODTqnQVcI3gUTXq8Qg=;
	b=mfY+Vuy8lkv9mG7xMaRBqxnlzwXqS/qshpMMKL19HI9C1JX7G9fUFkrhLbaW+TQ9KPRbtR
	OlfrSVbsRC1kLAd7RhW1idILuUvqfAgpiTeNDM/yA/Oek5j7ILs0F7Io1/lOzgszKPHVkC
	p7Or3xOHuxIBjhM3BI/DW9PhPVhgXfuQsSf5gWWYw5XFuRYdvvOytShtVDm6R9xaMV8SC9
	grUOCpTgSZIfuUNoBSWXOs3y8f9LQsok3/GyyFkKPEO2YCVKGGI6NrtyM80i6GNTNOAojA
	zLxX+/oo6cjSLd/OYrrYKkBoL6JPlN58b7DKdAvRuNO0MkzRZHL/gBVoXKA1hQ==
From: Antonin Godard <antonin.godard@bootlin.com>
To: docs@lists.yoctoproject.org,
	Trevor Woerner <twoerner@gmail.com>
Cc: Antonin Godard <antonin.godard@bootlin.com>
Subject: Re: [PATCH v2 00/18] docs: highlight code blocks as BitBake by default
Date: Wed, 16 Dec 2026 14:54:33 +0100
Message-ID: <179742910525.191337.14549179795402325095.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 16 Dec 2026 13:54:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10970

Applied to master, thanks!

[01/18] docs: show the prompt on commands that lack one
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D4eff3612184c
[02/18] test-manual/understand-autobuilder.rst: drop trailing JSON commas
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D
[03/18] brief-yoctoprojectqs: state the language of the blocks that are n=
ot BitBake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D8b13da7a5
[04/18] bsp-manual: state the language of the blocks that are not BitBake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3Dbda4b7a041e2
[05/18] contributor-guide: state the language of the blocks that are not =
BitBake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D61af7753c03a
[06/18] dev-manual: state the language of the blocks that are not BitBake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D5017b5498c53
[07/18] kernel-dev: state the language of the blocks that are not BitBake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D40144c06b4d2
[08/18] migration-guides: state the language of the blocks that are not B=
itBake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3Dd91e235b25c0
[09/18] overview-manual: state the language of the blocks that are not Bi=
tBake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D4fa9ff0b0c62
[10/18] profile-manual: state the language of the blocks that are not Bit=
Bake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3Db5e90c757c51
[11/18] ref-manual: state the language of the blocks that are not BitBake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3Dce18cad0fb3c
[12/18] security-manual: state the language of the blocks that are not Bi=
tBake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D97e43e056
[13/18] test-manual: state the language of the blocks that are not BitBak=
e
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D7c0364da0320
[14/18] toaster-manual: state the language of the blocks that are not Bit=
Bake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3Dc3d1d10d9460
[15/18] docs: show the examples the BitBake lexer misreads as text
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D664a72eb9752
[16/18] docs: drop the file-wide highlight directives
        https://git.yoctoproject.org/yocto-docs/commit/?id=3Db2d160027
[17/18] conf.py: default the highlight language to bitbake
        https://git.yoctoproject.org/yocto-docs/commit/?id=3D74c4124ad
[18/18] standards: describe how a code block states its language
        https://git.yoctoproject.org/yocto-docs/commit/?id=3Da48f8979a
