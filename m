Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798133824;
	b=RVks3DjwP1k0pfy1iBVIJCFckBiS1Z8Krvd6Mhv29w+zb/Ji79ga6Itnu/QpZ6nHyrUM
	 JWNp9Qk9Cj4jfpjR6r811scPNaTMJ11HrS9umgrojx8njmB5VwYPvso3x4h/GppSIm4oz
	 Jz2a+1hhhWeJVuRmTTGmVBQZn3piT18oYzceZ9oRfDM9x4crAfk/BE3OavTskGNi2yKgT
	 eHSoIXqOun+JlHI+eYePvjq7BRezy+TCQXv/GUQ3W/kYDc2NCn5I09finzijqIgQSEar7
	 yFgygIlZG0D7Rc7JYG60qcowQVRmR0KlXHFYoWDIjKO2JZBP/mLNM3A4bNiRSwvZKgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
	b=KNDgyPn9HYlsqNORoIGs5s6rwaZ0URioCVkOevDmV+20V67qmmBir5731d0uKvUbj7Wf
	 0fZ+QSzB+ixsHQvBFBeX0ccupAhI/Y4EKc2RjBhUezYbQmcE8EnAaBl9rL31EWTinquNB
	 HnP11FyEq2PC3YFVlBDv+z+mthr1/4dadYy0h0umSrF1Yt0YeViJFGFZo+XHGUzibmrML
	 w0YkyDlaEV8qFzCz9j4eTFUlsVgPK89RkAj16xZCQzkYkxKrDuCXG7iT/5wjWFrKBrpRW
	 Cu4cKbPMSpKVVaI5j3KhJ90A/hS7BSY0vfkWQHRuRi4so5L9fdBjvsFEz/BZc7mHrlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AqCl/ToS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D35606A321
	for <linux-hwmon@vger.kernel.org>; Thu, 24 Dec 2026 17:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D35606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqCl/ToS
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b92735a6a5so18359077b3.1
        for <linux-hwmon@vger.kernel.org>; Thu, 24 Dec 2026 09:37:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798133823; cv=none;
        d=google.com; s=arc-20260327;
        b=qYqOl3idOL0GjyzmdHF6QQgCBBQCSafAJHpGv4RU6yFLVFF4ZdtrwDK8dkWMFjeAHB
         GlnjRq7CA5SwAhxyVTgDUlJCOI7t1wy9WsVV51IwEzEiRsQIVSEZxU3VbAc+Ww+0rGGl
         kOwLbRUjOaNLuiDM98C8uyuuE/lJ19idwi4Ygcm6fVG9OW8db/2g8LN9dknWuOo69C4+
         1nUXgUvpQ/glI9pDLZUABzassNCcSiwjPNIbR6UoxVNlxfA9W7vKjk7oFc3xft7eWieg
         HA0wiGCtfox66ekReeEBClft27d9Vr5UbnjBM6Vt9ib3ncomftq/vNyYNoVBCUf7mFki
         oH2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        fh=AsvUWTNXIb7mdoNfYPRohxdJHT3a9X0Q6GK5+3w5Niw=;
        b=Zsdn+Ye3oThu3G0y0+5QPiOeZp1e0a62KhARqdvJEOa30QGYm+cfnM98cCbSPP1UVG
         ccTsTfrR+JPB2tJrKWuSGFXpAz+VBrNDK/bq7n/hA+JViJyEZ8anCWTHxzC68VfQzsxN
         8TmRh1WsuOsRjAHJxTznQBKIrhcXnX91S1aOagHxKQPOTUMvSXhKeKtARM4xL1loEjdx
         xCOkFuMFa4nIkI+dmpqYRL6/ux1DkWpZw4f/ybTKUGYdrKQ5mTaKUsknOPI+MsQTzzA9
         LLRRCMihzQgzMRWThM3CK4rQ8r87NzJYDm92CoHO7jsF/h7jTTgYpHOKETodxMYN7/+Y
         fUxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133823; x=1798738623; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        b=AqCl/ToS7RTBzYmUs3OWZaBUC8QSLBsZUMxbpx1MhTzvkzRWMb/RqMHNRSK98r+TUD
         3sVcStiUhSFw6Mxkd5Gf77PgGYD292YGZvw4ibbB53wEco5ZEW633pRj6LSWeYmSR9Y6
         Sh+bTNbYNFZC6TEscVNIXvriiG1o68cQ1NvMQyUxebIuj5NLisBh/D2IaK5b+//7grmh
         nVw4gzms5B/tEB4vd+e/DLDuNJN2KR4HkO1Z7WrAU52YkQlZKQ/PSZT7J+LwOoGV1zbB
         JznMSDUJnMWutmsCUuKWiRY2tS3CHTIVXcGA43EGNWK4OFmyWwpGyXbmnONWh0toZDol
         BdGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133823; x=1798738623;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        b=EvCJw8G2/8snNvymqs1d5r66b76Kdi3XNU05Ta1J3Q1JdQ+1O0mg3ERLB8ee4L94Ca
         dAvHyqgSTH9TwAiHdgVFUxw8zk3jLvLCvmmwExO9jc88SsqDidEKhpwnKfFLLZPO61FA
         yctqjBZF6uR/4YgPbRI0sCQ2gosU5oPoFbKX0cpnY5NH9aLKFY8EE42CX4LWWfQno19W
         EnzJ+y6GiOpdNnj/PO/b3juh3rYBMp9r967NlhfZHNyWRvT4PNYYRNHjYdOuRw8RlcjC
         3jpKM9gZ3tAfXa1QDaLbOB14WX/P6V5hvoPK4oxx7TI8+s4iD39zsNthSE/c1R+YaOMk
         GD4w==
X-Forwarded-Encrypted: i=1; AL+hErETtvsmgUgjP0blHYR1wpmSNEtxYddgrJfWag7iS+ySXFzvyvZxiGjV+MnosAPASaJUvFGmfn8eda5VcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHfEB9Rsp84my4xCYEVL/SElf7cFEPKEaARkRoOjkcWIduyBuq
	33DreKcVDhnzaYbCm5/v7nagpnpVxar4w+PM7p+tXO66AaCi+OfugKN29MLksj0hcXnw4xJs5/F
	ZrFwWC0ocnlbvHKCksb1oGNywRhOmSOQ=
X-Gm-Gg: AZFdTZdTX1rRzWgylocr0B5b3Ey/OoATCQKeU9CjLi0KAylTtTSZ8a0bg02Y0+fCnwD
	NzYySDo/SZBtRcaJLDNPNhIPC3YqqXHWhegyymWuD58vE3U8hRwmeFhWPznLikT9WiQqZbpviCF
	p1npnL5Lvu54i2FF8kTRf13bvGn6RmMOLvIucQIKFKMirVDhPhhH6ZsUh/tWD4ykyOYC+zpS0RK
	Ou4DA4lmfR81xZjDGcbD1NDKVaz70VmTdX69npRuCLv6u7u6fxzXNdECZSjGtjcUJfcv+mKtGvf
	7B96lRkDdGu0ykz1zIvonHyWfRIRUzkZwZVv/lEs6GBl9Ci+tPSuNuPZog+8OM1+JwHE0DNijIV
	eeWLWqi6RGDdgfa+KcUYKQ0tLWTWDYB9Qu/M5rKLnO/EnJF3aWz5GHNYfvGPvOMAk95LnWe39o2
	t9MYSeoZXmnNaE8oyFJUN+8InMMQlyx5pfGKb1H7JvGVYi9lUoYg==
X-Received: by 2002:a05:690e:4104:b0:67d:b8a9:2574 with SMTP id
 956f58d0204a3-6820eb1e9d3mr3276503d50.20.1798133822702; Thu, 24 Dec 2026
 09:37:02 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
 <20261224000739.19686-1-punnaysharma805@gmail.com> <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
In-Reply-To: <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 24 Dec 2026 23:06:51 +0530
X-Gm-Features: Aa3M54pwIv0ecOypEBa8n6kX1ZOz-XpdJSDFmSdsw30q3Uh70WW12W-E3l-LoAM
Message-ID: <CANw-i3k2Zor7YM81JYo-XiczKx6unjhM47BU5FiugmCtQJhCrA@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full speed
 via pwm1_enable
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Rong Zhang <i@rong.moe>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Armin Wolf <W_Armin@gmx.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Antheas Kapenekakis <lkml@antheas.dev>, Aditya Dash <mradityadash@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vladyslav,

On Thu, 2026-12-24 at 01:30 +0100, Vladyslav Karpenko wrote:
> May I add your Tested-by to v3, noting that Fan Test Data was ignored
> for the test?

Please leave it out for now. I will add the tag myself after I have
tested v3.

> I will wait a day or two for feedback on the warning and CMFT, test the
> warning on the 82XW, and send v3.

I recommend not rushing v3 as contributors/maintainers are not active due to
the holidays, so I'd wait until January when everybody is active again.

> Yes, I will send you the LZCN45WW DSDT and SSDT tables off-list,
> without the MSDM table.

I got them, thank you ;)

Thanks,
Punnay
