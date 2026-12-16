Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409441;
	b=n0DUtqoJ/WJcLZ+cktPL+jlDi4izMN3z5F5sJZG2tx/RTksmLBqVznHpHSRcCSRVZo90
	 XjDmh7aKLxQE1lLvVo4ojXCCbrU7+y/TFNGQFjPRfK8VK4uZjr7jqdpmJiz6K8Mkn/s5M
	 lJZFhuJE///GoRVvdNwYZ2oii2zKbFiYDCcWMtQfr0GSGH//7RCztFvOzjtoKP8A0qMGZ
	 jKAmeNneYtgw8Lh+GaM+tavp1bGaWWXe5gfjAK3xPJ+gke5ZH+9vW/RI51oax2f4VZbBb
	 kecYkHBSPglmLJQtNmMJr4QJA7mQt5vKNZozLwEyeuCtefDJU1cRvUMFfG17nKseyZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=BHE/30RCg4bYzMCjH9BfnMEFESD/LKXvp4r/27UM+BM=;
	b=ANjaD4Ro9FEpK9E1ESOkf5sy/tFxgFRWBZfa+7gy8JsQIVxYrNwDSXhP1HAsxTppm6FU
	 I588sW1F/2fOmaEmNFwUk0zmF/Lk6bnRrWYHtMlLwS3gjdCJtW3D6fehmPk80ThBkpg7d
	 W9HNyHWq17LIvUSgJFxSAaHBnn0GO5agBCngSQ9Q8pwGe+gcXnWsbHp+bBWaNb6Qnh/I7
	 OhoorImUcJ4c5kFACp7JzVYEpuTRRdRwei+twfm3fc2wPeDhdn4nzFiAp3nRmyQcz1y2K
	 BvtNv/2t1rvRPWQJA/dF8+AK8QvKyco7gRxmNyDH+hq20e4K9YZ+QDr2rdbvwIm421g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2FwkY3X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEA6606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 08:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BEA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2FwkY3X
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so1970211a12.1
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 00:24:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409439; cv=none;
        d=google.com; s=arc-20260327;
        b=nr+bhpdG3Wv0kNQV+1irnCHrdmJHBBhp+xasd1N4g+pY4KLum5gbuQxPgFlCTtq7vs
         nu7NjHpJbygqqgvA1tNLWVrrnVG1kQ1uXBfGc/5w4BDRxczSB0F92GCrBWodi/NO8F7a
         MWJIKUF4Lv/eYLkf0Pvp0zXPlnnjSuY2cMewLXLtUQ3gaI4RepWpXFbMQ+iYypm0gzLd
         O0QtjWS4yKPHwZgnNtNjz3VFkRRPACp9Ectth2ksPu6igYycuT3z8ZyOOJCrZIMHkYG0
         twhfGPQbEO2cQ8XJw6xgGUTNxTKXut50FICSLU+VWczpeRjhCJ2BlrppPUuI9eJ05jRf
         SGBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BHE/30RCg4bYzMCjH9BfnMEFESD/LKXvp4r/27UM+BM=;
        fh=ZHp/vbSh7F1a9W0KVMaIdxJ8MLGjGFra00B33Otily0=;
        b=HGRQ9nyeS2Do+VpPxZm4TO+RxeccaCMfL2dCoO3drulcyNfwJkn6FYhKQkJ/X/owDd
         v/qdbtRVhYNjMD1U1/B9rQu7KBMxM4NVUUdQ55Egn3+ktNaJ360LJs03Su+mxCwfo/dd
         IwT7wIjCF866zTbGpymTqyCzqWPfdKluhmDIVgQxpTEGVRqy3oS0fDRBbZRghFusRUN4
         rzIPbVzX616fJu5sKdOw5dkjG74NqjWgGU1z3O6UPxUz7e6YqpGOQDf3zh2oS0UelK7j
         cA9tMd2sQmqyVw+P8DY+SDuAYd3+dP5igTk69Z9OXmoXR+FCS3RFc1RX25SVTSbXnZbc
         DVsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797409439; x=1798014239; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHE/30RCg4bYzMCjH9BfnMEFESD/LKXvp4r/27UM+BM=;
        b=O2FwkY3X9jv45RF43PlxSZNtTn5+00QmQwcuEd7TJPUcJDavA1KIEoho1FtSU5OG1Y
         oqdcBNPI5T/jTJD7qMXgXe6Y1tyKL44dcefsdzDsQEIjyE3qcEMbPuZA5WgjR3TjYYk9
         Nvts0JXKqov1avm00E00oH9PLrbzSobg0986fAzuI88GmMtABEJMwS18gNO09tmlzAwA
         KSyztwoHU41HnDcjrX6gZOQq+LMpf5RxWGyepS2Q1Tsl2mVbsynQPiMZx1DZSM0goMlM
         1EW7ndR6r9SWJR7CfS78DPJ8LClkpfdc+ePz38fzuZ2f2mLl90/57KjUkB8KQfb7wKm0
         5tyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409439; x=1798014239;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BHE/30RCg4bYzMCjH9BfnMEFESD/LKXvp4r/27UM+BM=;
        b=YO3pJ8OT9t3rOJS1x/NsMIY5alzHTLrMSkQnS7ixJkiI0RVwNoinbVBTpnE+1yclCP
         CrU3d1r3omnIPv5cfPzGaZuSWpQPRyYXAa4b4mFAICtMsJDFwBmKLJugAtuhgGHvYvKu
         0oI3f5F4wQFGRQBivv6MuFMfGzTVDibW+F27G4ScOnyaJgEP5kQ1i7NWsOFflrEhdzOs
         zeHPpH3sj2znGOIWJZHgFvYrRBKDSpL6mkC7F/hTOGqUCRzOV/pVBkwjB5bS9Ab6ybaa
         oDZp9V0jYeC1PiHMiUDWvbdk60TOzCy5sqKfC12qJuFZjP7CZwmuUgMyjFhQogqhKk9Y
         ZF9Q==
X-Gm-Message-State: AB4q+uFNF7TSre5St1mAghKc74gExJwv9UHf9+aOUbWkt7mjgHLvbX+I
	zfBkWWlPQw/SWmaQjiL3teFR7P9aEWr1N+hOo+vlrjh+kGvaZ/OePMK9bjcgdwPVKd9zoOSxlCV
	ZP7CWCRvDwtH7lTJAEoKFaoe0o/u9aa0=
X-Gm-Gg: AZFdTZeKoHatElQLaaxc1g+VlF/TurcJOy3RP71GWNqeLYl1PpRWeTN6GC4W4WNhWTE
	Q03opJ/fd7eBovWQ3c0thKSku19fxFIVv5ywM9YiU9z4fFRRujL/gFElUhzyeFlnfxSH2kUn9gL
	9fJILvVx1uWXhn90hj/V/EybLpVxWuy5YoXYW6nJHUQoFuY8yDD+doMCgolliELoUthfmnM9h7X
	/H/J5b7zW0upSNKm1sNSZy1xSxAB90hW5xaWf/vQJaMZakIWTe2jIe8nDSXuyA4uh2zKpXP9leK
	UMc/+luLpt22Ymi7Aa4QNOQDwCntDURQEg0pNu/EA3Yc+EyEvwLnknyxV/G/5JdIpQeCGLVMyOp
	V9q0aqCA3rs3Uixp95dYI7FdX607wSWxFwYzZlQEgujcH/S38osuYyZBV
X-Received: by 2002:a05:6402:42c8:b0:6c6:fc88:7613 with SMTP id
 4fb4d7f45d1cf-6c96284624dmr887180a12.42.1797409438505; Wed, 16 Dec 2026
 00:23:58 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215221920.147435-1-killallthehumans@gmail.com>
 <3b82aae9-2fec-4816-84e7-2d16895d58fc@roeck-us.net> <CAMXKxQA6Qq2YeeXsyGm7Z+V0=vuvcy0NSk1f5U=xACg3xeXcMA@mail.gmail.com>
In-Reply-To: <CAMXKxQA6Qq2YeeXsyGm7Z+V0=vuvcy0NSk1f5U=xACg3xeXcMA@mail.gmail.com>
From: Darren Horrocks <killallthehumans@gmail.com>
Date: Wed, 16 Dec 2026 08:23:46 +0000
X-Gm-Features: Aa3M54oUQ2jgJP0aJ8Mv1VC1A7O36Mgi3Ax-AdT7qxpzl2nf9jRfKMwqqX0Ws7E
Message-ID: <CAMXKxQDbFcBxziyfPGNnFH2g7winuQYgar=sRof3CT7tdWS5DQ@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (nct6683) Add fan control for MSI boards with NCT6687D
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I am a real person.

What's the problem with the patch?


On Wed, 16 Dec 2026 at 08:17, Darren Horrocks
<killallthehumans@gmail.com> wrote:
>
> I am a real person?
>
> On Wed, 16 Dec 2026, 06:09 Guenter Roeck, <linux@roeck-us.net> wrote:
>>
>> On Tue, Dec 15, 2026 at 10:19:20PM +0000, bizzehdee wrote:
>> > MSI boards with an NCT6687D (customer IDs 0x200, 0x201 and 0x207) report
>> > their fans and duty cycles through nct6683, but the duty cycles are
>> > read-only. These boards control fans 1-8 through the same registers that
>> > the driver already uses for the CPU and pump fans of the NCT6687D-R: the
>> > manual mode bits at 0xa00, the duty cycle commands at 0xa28-0xa2f, and
>> > the configuration phase handshake through 0xa01 and 0xcf8.
>> >
>> > The out-of-tree nct6687 driver has controlled the fans of these boards
>> > through these registers for several years.
>> >
>> > Enable fan control on the fan outputs of these boards, so that
>> > pwmN_enable and pwmN become writable for pwm1 to pwm8, with the behaviour
>> > already documented for the NCT6687D-R: pwmN is only writable in manual
>> > mode, and fans set to manual mode through the driver return to automatic
>> > mode when it is unloaded and to manual mode on resume.
>> >
>> > Link: https://github.com/Fred78290/nct6687d
>> > Signed-off-by: bizzehdee <killallthehumans@gmail.com>
>>
>> I can only accept patches from real persons, sorry.
>>
>> Guenter
