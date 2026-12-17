Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19771.1797510952926145392
 for <docs@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 04:35:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=OMmSOuf0;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B51941A1AF5
	for <docs@lists.yoctoproject.org>; Thu, 17 Dec 2026 12:35:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 82C82604ED;
	Thu, 17 Dec 2026 12:35:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CCA6A103C1249;
	Thu, 17 Dec 2026 13:35:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797510946; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YkEC1CFB4QcxhNunuQRYpJtL0fbjD+fjkUz1uGvUvj4=;
	b=OMmSOuf07elCwAIeOvyARiPdn5OmoKmY9CE2PGuWN6oT2HS7Fiql8OtMB+lxU8E+Uds/e8
	L5UdbKIgwD+kmne31jCxbp5LbXINffMYiG59wYrRmw/LssZKVzA0Q0klLz+lXhuRcq16n4
	dsKK/h0KjAedOqbZ48ZDFjyn73SqHLZFOTtvRR2T3r2vmjeRw6yqk/zmbTS4RAhzgCurav
	e/TpNJga0QRUrAeoMxdtObvKdInxhZTkMj5D+fwuTxQ0Wj1SKYh7cX9LtkflkriIEy3DBm
	GEobnOTVOWNdw/Oa52sfTOX6QIwYkLVYROAD1uUR6KfOm4Q9xTmc40BfEuFmjQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 13:35:44 +0100
Message-Id: <DNN0G7VJ6DCO.3CYMV977ZF2M7@bootlin.com>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Richard Purdie" <richard.purdie@linuxfoundation.org>,
 <tim.orling@konsulko.com>, <docs@lists.yoctoproject.org>
Subject: Re: [docs] [PATCH] ref-manual/qa-checks.rst: document perl-rdeps
References: <20261130183439.2471243-1-tim.orling@konsulko.com>
 <DNMYGVTXC2SX.1W09WGDVNJRL8@bootlin.com>
 <86a6233d0cc183c80f6958185461262bd04d7ee9.camel@linuxfoundation.org>
In-Reply-To: <86a6233d0cc183c80f6958185461262bd04d7ee9.camel@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 17 Dec 2026 12:35:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10973

On Thu Dec 17, 2026 at 1:06 PM CET, Richard Purdie wrote:
> On Thu, 2026-12-17 at 12:02 +0100, Antonin Godard via docs wrote:
>> On Mon Nov 30, 2026 at 7:34 PM CET, Tim Orling via docs wrote:
>> > Document the opt-in perl-rdeps QA check added by the oe-core series
>> > "perl: generate module dependencies with perl.req", which reports Perl
>> > modules a package uses but its RDEPENDS do not provide.
>> >=20
>> > Tested with "make html": no new warnings.
>> >=20
>> > AI-Generated: Uses Claude Code (Claude Opus 5.5)
>> > Signed-off-by: Tim Orling <tim.orling@konsulko.com>
>> > ---
>> > NOTE: Depends on series not yet merged to oe-core
>>=20
>> I see this hasn't made it upstream yet, which is why I held off reviewin=
g this
>> yet. Don't mind reminding me to review this patch if I miss the merge on
>> OE-Core.
>
> It merged last night!

Ha! what a timing. Thanks for the heads-up :)

Antonin
