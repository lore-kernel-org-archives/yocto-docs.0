Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13265.1796638754051043999
 for <docs@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 02:19:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=asiX0Xaz;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id F3D6E1A19B6;
	Mon,  7 Dec 2026 10:19:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C14D8602E2;
	Mon,  7 Dec 2026 10:19:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9314A11EA1C7C;
	Mon, 07 Dec 2026 11:19:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796638751; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tT8SJhSWhjRqWjZtqIpUndf8IN+BsM/ehYUknUNGeAs=;
	b=asiX0Xaz2i5kSNywP6X1jdOQmFC/Ms2pMklDsHQEmxPcnPdBU1jO+CJaNbFYthIts86Ad4
	tNAwLxewDZtctByNMEU2TlCMpl9ZIhXZBqWyzgPXQecLPAFQOm1TrjlJla7RlmY9fm0TaS
	a27M2DbHMWuaH9SQl83Z6MKO7a3ioorpQrf1wUpwGzbZz8UaZPgccQsjgbXOUIwcGW7ZZa
	rvdC9MW+CeyjLUBIDJ7Y84RqQwYRma4Z8Ny7GmJtKwEzya8mmiIOaMuUw62YW0zNoReN5P
	ssXmr6/CecC168jjuTQdyiYozy8eJsKKwxphJ/CyqcPfg3JCFRgfj0cy8fKFRw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 11:19:08 +0100
Message-Id: <DNEFA6UGSV9K.1WVK0UDWOSKYL@bootlin.com>
Cc: "paul@pbarker.dev" <paul@pbarker.dev>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Daniel Turull" <daniel.turull@ericsson.com>,
 "docs@lists.yoctoproject.org" <docs@lists.yoctoproject.org>
Subject: Re: [docs] [PATCH] contributor-guide/submit-changes.rst: document
 sending patches via B4 Relay
References: <20261207-b4-send-v1-1-4b718c6d2129@ericsson.com>
 <DNEEGCRKJB1L.3SRN9ZBKR3D9O@bootlin.com>
 <ed96e470394bb02baef5fecb9ecbe6e2fb9cb53b.camel@ericsson.com>
In-Reply-To: <ed96e470394bb02baef5fecb9ecbe6e2fb9cb53b.camel@ericsson.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Mon, 07 Dec 2026 10:19:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10925

On Mon Dec 7, 2026 at 11:02 AM CET, Daniel Turull wrote:
[...]
>> Here, you can recommend the alternative approach which is to use --set-p=
refixes,
>> which predates --set-presubject.
>>
>> Note that setting presubject/prefixes may very well be already set by th=
e
>> .b4-config file. You can say that, so that users can avoid it if not nee=
ded.
>>
>
> Somehow the prefix from .git/config did not work nicely with the auh and =
I was
> getting rejected by the relay
>
> For example:
> .git/config:
> [format]
>         subjectprefix =3D "auh][PATCH"
>
> git format-patch gives a subject like:
> Subject: [auh][PATCH] abc
>
> b4 changes it to:
> [auh PATCH] abc
>
> Causing the error in the endpoint
>
> Reflecting via web endpoint https://lkml.kernel.org/_b4_submit
> Error from endpoint: This service only accepts patches
> ---
> CRITICAL: Was not able to send messages.
>
> Then with prefixes:
> b4 prep --set-prefixes "[auh]"
>
> b4 creates a subject
>  [PATCH [auh]]
>
> which changes how format-patch sends the emails and it has been documente=
d.
>
> The only way that I found it to work was with presubject.

Yes, that's a known issue, and it is the reason why I contributed the presu=
bject[1]
feature in the first place. So you have to resort to --set-prefixes "auh". =
The
patch will show as "[PATCH auh]", but that's fine I guess.

[1]: https://lore.kernel.org/tools/20250627-send-presubject-v1-1-f8e11fda15=
43@bootlin.com/

Antonin
