Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796326627;
	b=ytC1FqZgXccmEMZJOwI4HDAkvcTpS0SNlgF8roVIgNh/Wv+Zwokw6bZOJKpnXSvVC+ay
	 w/xVixfCwsQk6r4uJWBBxBn5Es9E0QhLLBWJJSsPgBvH6WaSNg9niuUlt7gDJNiLbn4YK
	 Aht/0rzs8nlXbXMmHqGwJOjWYc835xVCKFj6YF3sjDUaRZD4y0jZ+Bfcqum2hIsFMOPki
	 G8Vyxg5ZAwyw4c2yO+T/AW7nmSrTXzWubja8EAP+5fzuBG2A2uckbuH/TnSONmR28rH3o
	 EBhp1KM487oHhOOdKfLfbVPC2GkIP6cSPFaU6/HtBQu2UK9At0pveZI1AsGU1ApfQMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
	b=nf31ULcoftjVwWztWbL+IFwQ5y3MlxaX30mkTS1TQXdtbsgLB1e4PLz4d87ZR1FxlF1i
	 JIfsDqq897uBipMkHZHhWwngk6C4O0MPye0qVlISye6hegODbfteHF+q1xHTA0kSQSi/h
	 VIqyDlYBGeZxFD9i9eKTquzt+/OO4dXl32bd+tNZ/VnAR6rieIBugZmTjY4sZYn28eF4V
	 QgpkN1I8WmIiqVCNo6CTk7ewhAE6dffFvhgRWqlZt+p+bAoM65CRm4rf8yKac0w0dR/0t
	 LCppqm4UIX9VwKgcQb/1LGlH+4LVtmRbet03rSJjTwzMbSci+zOf/yxGMXVxNkc7tLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ1Gclym;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644F960A3807
	for <linux-hwmon@vger.kernel.org>; Thu,  3 Dec 2026 19:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644F960A3807
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ1Gclym
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-679aeeddc6bso153408d50.2
        for <linux-hwmon@vger.kernel.org>; Thu, 03 Dec 2026 11:37:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796326626; cv=none;
        d=google.com; s=arc-20260327;
        b=VJgXRZj/KdjN+3xVRxYpTBU4V43Kmf0lTdTn6xXQunA4E7KnVfGoiRJ1/jlpjZfXjo
         j+CC1aFsQSX+zigMnNzy+vSKaNHUkp+vwZyQS2mORDmN/iIG+Qbj1prPvsy7rwU/unKe
         jjWz+jGG+7235E1Zrb20ViV2daxG5r1O9+KkMWjTeXQVfy0nP78hRgch6qP2on3tlywl
         DkouBTws46wLyE6fw9Dv98Lnx7uSwmnG19wqkfFFqdbBe88IKC4ZBsbioKgcvlnC0Gy8
         gGAMwBD6PAq20VlI/aLMK9mKSSUXSufBv0TmNjQPEfgsmBJKWaXHoYnHIAyrgUOWHfUm
         nkeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        fh=YDnlMVIq5N5Sx/yjBFnOqTR0i9ikj1BTHcYJ4f3CGEM=;
        b=pdNNoq6RbFVlsACk9jVonuuc9imSEtYDwHnBnD6HVGFGupVYkP6oaOqXrM+iiKtnXQ
         rcmFFxaukQIQ/74Dpg1X6wLydX6VlespzfbYDf51OIdHQF4FgK9knO1iPTt5CwKkEV5u
         9irSogTgukCo07Zd8NU/605CdbchglmXnqZ6nCtwA6Q1Su1FYI5lQj+HDfCBpRfBbb+U
         CSeR5+q3RpnbbSLNGBsXiyEBY7QtcOixWtfy4Ro1LPKycZsu3MONrUlwDtEXHDeXPLJD
         j4BxOylSY+nJvH+dlORue2KDvgqDu4HvPiSBd5lRw/HgMvdVioq9bShHBi8a6pxLWc/A
         qtdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326626; x=1796931426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        b=dQ1Gclymu8CdC0i7evRvvave99Z5HWOl7UDW2in7PzbhhimoOg3rC7vO3RP93ySeb4
         xktBwMKEJbCqtrNxpXVUkv01K6N/Y4q4RQ7dEbhBKmtVq8MGx0AFGo1NTUWw+FnTVIZE
         CbXXeaqtpQ8wN+EfNqm5dPci2njVHQjVcSiE5bck+hl41a+342tnw0juIOE2KsiTLikz
         1vrO9w3Lr18C2SwHZc9ocwDLY9MhMC82Pa5egfH/J9JWI7VpCKCSDF4ZN80pShSfe4R6
         6sEzhrz3XwtC0h2qv5gN2L3J3LeXWaW/8XnFFACtk3v1au1newARU+aHQQF4YHTg+HBV
         3NSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326626; x=1796931426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        b=F+hr5/T+vb5ShuuskpmE5wO3e68/2qqHtZKIv9WTurKziXtnbPMF1SSp+kHJsVXXpS
         O73prN8q7oiuCp3MOsNUAf5c5aTJUOqQZlilseVu6NP3ikvS8BaVnz7kMYs6dA5A1WDy
         KkTA0H9Op4I4ONMrcY+1eLJoo7YBTHFxQVC34BOdPUMJNjkgAEd+l/A0q2MOeilkU+z4
         AHsY4nlsnxJdluH1URy9yaXf/G8xAHPmgobQi/WF/qaHZDo4s/r2AzS5AXm8N22Wuc3r
         0GBzXsPIyov2zjW5UkssAIO3nQUOicPVWnggj8ZJEnc6PRerVSaHAsLhK3OTW7aGO1MI
         LuqA==
X-Forwarded-Encrypted: i=1; AL+hErHYeoneYkrkh4miArlYEjRgYZqUq7PLlKaEGLxDI+j6+XI79fBKKbzp6iec0HT38Y2oAsBEQBqxDgR7wg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/su3c717CRrXzoBx7HsdSuIfg66ReKegdjwoNPblCwH/okPBK3
	hzxfB6YmaoRfdaBZw1xKGHtot137y9f5TEqXrM0WY4NTKzg9RY4/3lHjyu8h4fAzR6bh7z3PmsA
	simTx25ZF99400KKVYzMKbqqP2GUt6XA=
X-Gm-Gg: AZFdTZfwrM+TUnt9bEZPwN61ax9ySuvVWom7rog/EwhkRko4h+DsnHtZLbteXYBwG3s
	mjFDWmiipFX1PrUm1+s7cV+01x1RbjXKlaNY3av5YHcD2ek//3Ssj+hMi13gtLl2i9WqaWITFN1
	shmjHTd6HxLjyDa5Ppme5epVfDyiRBLSL0T6KaKhMsGj86SwxLLekRlAfAFAaQPRhfzKzo3cw4Q
	0uKqhHteajkX64bGm34Ia3IoRINKvpjWod4EtZQO1hOUK/31VsBOAoyrWzdj1d4/k00L3GJwt5m
	6uACntoBz0DAbgNnVV0fYKlgrcEPS1b4A/dhfypAJu8ABXH7pkGKOBQS19qQA1GLnkLSzW0C5JC
	rNPRSRhpdLqNcd3D6+n1ve2liXSdsD8sh0yETMx2x4KPT6mxA4cblIPI4OD2aqSbjD2WG
X-Received: by 2002:a05:690e:1905:b0:67b:e67a:da38 with SMTP id
 956f58d0204a3-67df4423620mr19431198d50.21.1796326626475; Thu, 03 Dec 2026
 11:37:06 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
 <20261202-max17135-v1-2-beae6b70d575@gmail.com> <sashiko-outbox-246267@kernel.org>
In-Reply-To: <sashiko-outbox-246267@kernel.org>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Thu, 3 Dec 2026 20:36:55 +0100
X-Gm-Features: Aa3M54r-Y7QzU7faXA2Vt6gLfdoKfBNtyLjIQd_bJS5YKnTjHEd6dm5TkrnVfaw
Message-ID: <CALcvxfELVjWeUDeCL0mWQCAwb652nYf5GAwSQtsGZCXnubC_=Q@mail.gmail.com>
Subject: Re: [PATCH 2/3] regulator: Add Maxim MAX17135 driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, Mark Brown <broonie@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:54=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> Can constraint clamping during devm_regulator_register() prematurely mark
> ddata->vcom_programmed true when the device tree defines a voltage range
> (min < max)?

I have a fix ready for this and will include it in v2, together with any
other feedback. The driver then reads DVR once in probe, before the VCOM
regulator is registered, and remembers whether the chip is calibrated. A
voltage that the core applies during registration no longer sets
vcom_programmed, so an uncalibrated chip keeps VCOM off until a consumer
sets a voltage.

Warm regards,

Michiel
