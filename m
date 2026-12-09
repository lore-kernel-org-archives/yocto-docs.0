Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6983.1796811182892029224
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 02:13:03 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=IUjMsE70;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 479CF4E41924;
	Wed,  9 Dec 2026 10:13:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1E04C601DE;
	Wed,  9 Dec 2026 10:13:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EEA2911ED08C5;
	Wed, 09 Dec 2026 11:12:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796811180; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7mem1+wuuMK+0Pub/+Y/XQ94pYUFiOQ4+xw6p4Yxz34=;
	b=IUjMsE70q5rfZ5NW5+sPOHg29+zKBAVDnIptxx2OTCbxNG3KM01IU20CNo2EBawIYoSqyJ
	aCZ00P6krdp4z+cTfuG40uKkt0+HDTMU8HusqERSQm4pObysn8eLSut3T6o++X5E6mq58g
	h6wX9bvMoF2Jqe7NCz5yVFA4fi2V4QgN0//pD56TBUIO2YejzcFRPfymkyZ9nRXo+wIGp1
	ID68x92q5eeZRuro5405UNR2Om8m251utpM7febXV67kYqASCou2xk27jiXiaUTrJ4lXsx
	TPPnOR4FkOW5PhHp/m+HY5yMQIuaz4GjKiVVILVbviqOkl5ys4yVTfdHIuAe8g==
From: Antonin Godard <antonin.godard@bootlin.com>
To: docs@lists.yoctoproject.org,
	Trevor Woerner <twoerner@gmail.com>
Cc: Antonin Godard <antonin.godard@bootlin.com>
Subject: Re: [PATCH v3 0/4] sphinx: add lexers for wic kickstart files and pydevshell sessions
Date: Wed,  9 Dec 2026 11:11:26 +0100
Message-ID: <179681082459.72383.12655885688013303550.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127120528.837051-1-twoerner@gmail.com>
References: <20261127120528.837051-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 10:13:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10932

Applied to master, thanks!

[1/4] sphinx: add a lexer for wic kickstart files
      https://git.yoctoproject.org/yocto-docs/commit/?id=3D1ec10837db86
[2/4] docs: use the wks lexer for the kickstart examples
      https://git.yoctoproject.org/yocto-docs/commit/?id=3D7135fc85ce6c
[3/4] sphinx: add a lexer for pydevshell sessions
      https://git.yoctoproject.org/yocto-docs/commit/?id=3D982376f0ff3a
[4/4] dev-manual: use the pydevshell lexer for the session example
      https://git.yoctoproject.org/yocto-docs/commit/?id=3D4e2bc8f6e
