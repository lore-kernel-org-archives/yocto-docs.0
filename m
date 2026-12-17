Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19310.1797509208980185752
 for <docs@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 04:06:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=drGb4JxX;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so4032655e9.3
        for <docs@lists.yoctoproject.org>; Thu, 17 Dec 2026 04:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797509207; x=1798114007; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ORnydKK6VxKPOPBmr/YlbKJ00WzIP5v+xUNVeUdtqnk=;
        b=drGb4JxXqITaioz1ZnuzpYHKdUkhXtBTBPHkluNt2ScbR0ACWEqK7Y3Y05NsoOifu/
         8sKFnJC7bEy0M9OmDwc9Fa03sn6jx2gmOhkx9pqebIiuMfcpPPXu5an0CS2PmwUZ6izF
         bhy+PwjcEc8dpEbk3BPSYGEM8k9b0/3BJD8Rg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509207; x=1798114007;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ORnydKK6VxKPOPBmr/YlbKJ00WzIP5v+xUNVeUdtqnk=;
        b=oKlFuWzAgac1TaP+kfY66MHcpKkD7YWmpONLUz4eGc/d3azw/J8/qIqkJKI9nm6KNP
         eYNLyuoi3HjH4LXGCUH/nNA7O+fyN5sCxPW59WoaeSACxvPDi+P1sy1phsb8so0xVGH7
         OeZesWBhf2vIxQvw0yIpMA9gHKIlvvG801V/wdU0gA8CEuUc5x7s9gH3jnfIGFtI9neB
         HlpXdWZtOGX8BTe8SGvE+VyWHNpoothcQgGmwkQcbYFivtLBb983z2ZIfSfY5fYLyAkb
         8bA8Wb57w7lmwwdE1OOQzqXktSgEojcIHuPBquID3on0U0ray9QB3nKFmzjjlPpT2ZP2
         bp9Q==
X-Forwarded-Encrypted: i=1; AL+hErFNfCFpopjH4tYFhuoDyRLVqILm+xEaOE3jVXeXVw1b0/lLC1VNzTRhbeGBrdWqKPkHO6IL@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uFBA9ZlFinchIWW0rBUVGLsEyFdnwPu9q8sgi0q2pkbTDIdrkkh
	z+LSPOGPMB5DbsZU1VETdeiGNmRoH/4Q+uxK6DAZ/5hI9dcmJ7Ti44QcC/6/Xwm1viA=
X-Gm-Gg: AZFdTZf3A9oJ65LNSsXEbBE0TEpSICfq1cwkIvZi5GI34C+c5YZ8GJKCjS+dSESJifW
	eL+b7RddMqCOcM8tFPb7cgEenI465vj3I5fP9NKqKIRHxC5Iyj/OTBYnK5/Gl1FL7lOftivG7e3
	RigD/dpnTOS5hfZ7xXxO/vDSET/aAmsOImskeo/fgdTCuZOr7X5JlTJRSNSSpE35GOIdQz/7xe3
	3hdsTcmkZ5ktvBs3lkmRiP2Z87oG0SE8DvJsi6HeXRPpgEkU/ZIce4H4tI3260huqHnDmm/G8Qs
	PqPAVrg9tmtInlCApsLRfFIWoyZtm9IzTA7rhOzHsIEjYXFrtH6P7kVqGUOz8klw+qtAloPAXqR
	9+PFMQVdky3lbxtE0g/JtQfud7Jpd91yreTiv8OPDm5o3+NF8rXAgx+yx5NEIQsgclhL7TMt1Ve
	HmdSV7djkEc2brMMT6jgp/0awlCd/t3dcozQP7ARqZV1EMMIa/M+upJu2O6TZwWzdAcsJmC+3cO
	1HHDaBo1QkaADkHFAXNn38i3dlaNAAX3rLCye3U18vNA8uinMC+jn7OOjDsxMNjEgKcx5mOPvLg
	rq9h78e5YPlGPX6nuev/YMqFXmX8NzcXbo4wUrSrtZaoXdpQC5qw5Qyxj/DJncGclI9YWS5gmdr
	ezBlrHdAVdEffH+87m+2NfFsHRNObGUY=
X-Received: by 2002:a05:600c:698d:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd9e069888mr26854035e9.4.1797509207180;
        Thu, 17 Dec 2026 04:06:47 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:b9ee:f:cd3c:50fc? ([2001:8b0:aba:5f3c:b9ee:f:cd3c:50fc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm200713405e9.12.2026.12.17.04.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:06:46 -0800 (PST)
Message-ID: <86a6233d0cc183c80f6958185461262bd04d7ee9.camel@linuxfoundation.org>
Subject: Re: [docs] [PATCH] ref-manual/qa-checks.rst: document perl-rdeps
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: antonin.godard@bootlin.com, tim.orling@konsulko.com, 
	docs@lists.yoctoproject.org
Date: Thu, 17 Dec 2026 12:06:45 +0000
In-Reply-To: <DNMYGVTXC2SX.1W09WGDVNJRL8@bootlin.com>
References: <20261130183439.2471243-1-tim.orling@konsulko.com>
	 <DNMYGVTXC2SX.1W09WGDVNJRL8@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 17 Dec 2026 12:06:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10972

On Thu, 2026-12-17 at 12:02 +0100, Antonin Godard via docs wrote:
> On Mon Nov 30, 2026 at 7:34 PM CET, Tim Orling via docs wrote:
> > Document the opt-in perl-rdeps QA check added by the oe-core series
> > "perl: generate module dependencies with perl.req", which reports Perl
> > modules a package uses but its RDEPENDS do not provide.
> >=20
> > Tested with "make html": no new warnings.
> >=20
> > AI-Generated: Uses Claude Code (Claude Opus 5.5)
> > Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> > ---
> > NOTE: Depends on series not yet merged to oe-core
>=20
> I see this hasn't made it upstream yet, which is why I held off reviewing=
 this
> yet. Don't mind reminding me to review this patch if I miss the merge on
> OE-Core.

It merged last night!

Cheers,

Richard
