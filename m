Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528716;
	b=AuZeuPbSNNLfy5Y4jz7gP7NgGIQlfgrqe4wIH/p5W19UcBiI5I7sSmVhqsK+0pTsbq4r
	 ekAwneFR1XponClV2CXjldr75QwFHfRW0JffIjQ2b0hMo8pD7d/TzI4KkOpTGjMFB/XiH
	 KJXBm0xhkNljuTF2iwqcsGwJJfAFo0tWlRF9pxTNPVMVkv3s11PfUQxxLykzccYoIlbM9
	 z5hQHNntCgzv/U84WiOakq2qAzniYIBCf+nTA0zp1krEK9U7bwpLXUltzvDXDUNyRI0hn
	 6jx+PqEMgs7KWNOPvOpuGCuPy+GppYHF7JGi9/pN7q32WrFGX2DpM0QAAxaWDrZJ9sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8XjmU5Om6BcZH5Hk4RzQDc1Cj+YG01EZO6QrOCdKME=;
	b=WAR8gmYOGG24BE7U6GJg0aiRyo2BYKFV6w6QLS1UZUIi/J8gkczHyp1Rh1mo2sWEbGO+
	 6tT8/ZEx3Q43d9XNth5BSUb1Jm4i79uhBSxXIPmzL9YnMxdI2tzc/1KJFGjnFpZ086ahW
	 /J8M0cgNe8zsG8feupZna/5jwvEcmMAnfUgGU/Gzw33hXJgwrSXcsm1u9k7nM0Kl+o/k/
	 qaI43ksE0pS08V/8P7Pau6vKqePnjeVYa/624QNLDCBf5Z6iwRAUya/9IX/plxxu/UEjR
	 w1qViTVF/3CjHqM440Jr4wMrvLBrc/wHChfabpc9YwP0pLyvlOiMuubiFlkcCSRVeGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgqveNuW;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237B6606A685
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 17:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237B6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgqveNuW
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so573282f8f.0
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 09:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528714; x=1798133514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8XjmU5Om6BcZH5Hk4RzQDc1Cj+YG01EZO6QrOCdKME=;
        b=rgqveNuWEqxQRwT/s0v9+VQ89A6/3+XTVurEJcUC/aeLDSxODfdcNJw7iE12LcXoyf
         iSOfI7yehUC6NhYd7DskLHtOmgXpyPzFTTEviXipw+moPZ0Udg1BoY2nKlGqhXakhA/2
         8wkW9hkJKO4Vky9KnkTcQKJF85n+xu90NRg7qMO3deDH4KW2eWtRkEvVtipZvxdsEmuw
         FCnrJGuUY5u4/keLxi3+8yqCX5y6bWreViO+u8H1+VFXL85NZEG+jQKVcF3hVMBWPEuF
         fIpnLzv7CRPd1+LaLEUd2JzJvQnaIIo0t/NQIrYWIX6LGnlBDuIAMX451sbHpJrdjxkI
         I+Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528714; x=1798133514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8XjmU5Om6BcZH5Hk4RzQDc1Cj+YG01EZO6QrOCdKME=;
        b=bIuYXLGg1A37Wi47OfIoI000yTCYRwgUIXLfVg67iYzMjM1olrQnhsK/YJDgdHqC2K
         OkYZig7ifmR+A54aAMYvfwN+prUZrZWnVYG4Z+GoV3rjoKIzKvDQHO35QTQbVngdS+7M
         NkA8XeJEoj9vAgr4vxvWCdaqhOq/yMd9r5YOAUxvsZa/RvNu2tTw1U06gNv9GSGPP+gA
         5fRDDEQKxv3sNCzYS/5WVTGLnliAaNduvZqOwCnasagFpI1SqDabEvtEy6qxRE1ZVT3u
         Xo8OGR5INbvTVRSqK2mPJqyZWXXNF0YC+Sl06FNcC74lOUkD9JyfukTk8oGRGBVpmOqe
         QnjQ==
X-Forwarded-Encrypted: i=1; AL+hErEgEFwN3wWiTO3beS8dXgIytx9X+7WuyPXfjraS11MSBIs7pfZKZCxcHgmyp34vhUC7kQ0xCqCnqnTN9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUm99KiQAkvrZVk9V6SjnfSCTY+AEcOPw8qaW2FoLs9hEZgzUI
	69uu3f+nyUw9aj4jyzZblzDsVukJY4RHEd9yW4f0v5Fd0oQjF802B8jz
X-Gm-Gg: AZFdTZdAK0MQ1hTDEAYFz4GP46mZhFKVMMnB+C6F2j04pi44LVRQ6EIqFE0XN0Flu4G
	n+fqAkqBjIlevSewaVm/Qy1aQb+8k7uAqsyoRp28x2xcORvNAR9FknX8zy0GhSDt1hVnCVgtyMU
	bkCBlhLEGkA8eOdq+XFqXwXRk/GQcX2UOBg0lcqBjk20pOnwfKv9R+J0Xx6I4LXvN22VcDOVw85
	To9EC/OSwSHO6AjfpShoVWi0YHOhwEZpmvusCNq8vHsvM7hIM4yiDeGxkO1zxToZH4ZmhE4jrIc
	pyyD86idrogsu88QbQxV4JUsYkqdBEhsxxJXT1aZwQxvZ1AjgZ/BM+STk/H8PxzyDBeVzcX3x12
	sUS1Tj8q3c92dQgpeaoaquPSHq1Cke6hFH4aYRnUfR88Y0FRVUCIJbvAVj8gY5u8sA7T6NFBXiw
	heR/9JkdJsRRKrZOOSaJ2iiH/feAXwUtdEGJ1qpwwCelnJtxIUlPW/049vXG54YyiheOM4FCyX4
	uZnSl3DwbH9Tk80+OspmTUsrm8L2rgSMSt6B7tHJ/hYDF6E+gADQpKHQZC3o7pJLyGpd4+NfQx8
	20wMqrVna3fOAwrf8GnFIhjaRL2JEUJn0bYvRYP1ANPEkeKgf1fxzvz718V9UtNGVQaCd7L8/n1
	aBihFxFejpigYpLOXAdZsYTPlgvUxU8Y0doj7W+ZlwmdS81ut6IBjwUbsLaX+0Dg=
X-Received: by 2002:a05:6000:45ca:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4ec1e70a006mr3584009f8f.15.1797528714052;
        Thu, 17 Dec 2026 09:31:54 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm13927914f8f.41.2026.12.17.09.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:31:53 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Punnay Sharma <punnaysharma805@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Antheas Kapenekakis <lkml@antheas.dev>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
Date: Thu, 17 Dec 2026 18:31:52 +0100
Message-ID: <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179752762327.969794.12324754289861664185.b4-review@b4>
References: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com> <179752762327.969794.12324754289861664185.b4-review@b4>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Rong,

On Fri, Dec 18, 2026 at 01:13:43AM +0800, Rong Zhang wrote:
> The timing is not very good. We are close to the v7.4 final release. I
> don't want to introduce more non-trivial changes this late.
>
> Meanwhile, Punnay Sharma is also working on adding support for Fan
> Method, i.e., custom fan curves. I'd suggest you coordinate with them
> and add Fan Fullspeed + Fan Method support in the same series.

Makes sense, I will hold off on v2 until the next cycle.

> > and pwm1_enable works with lenovo-wmi-gamezone unloaded.
>
> What if the device boots with balanced mode selected?

Then writing 0 still succeeds and reads back 0, but the fans stay on the
automatic curve: on 82XW the EC acts on the switch only in custom on AC,
and without lenovo-wmi-gamezone there is no platform_profile path to
select custom. In my unloaded test, custom was already active before
unloading the module, so it only showed that the HWMON path itself does
not depend on gamezone.

> I suppose the limitation only exists on some devices, i.e., not all. I
> don't want to introduce more DMI quirk tables, so it's acceptable as
> long as the behavior is documented.

Good, I will document the behavior without naming the specific model,
and drop the first .rst hunk once your v2 is out.

> Why two flags? You can multiplex the same one at probe-time and at
> run-time. Let's call the unified one "expose_fullspeed".

Will do, and I will fold in the switch-statement integration, inlined
fullspeed set calls, and the comment on the valid == 0 check.

Punnay, my LOQ 16IRH8 exposes both Fan Method and Fan Table Data WMI
devices (without Fan Test Data), so I can test your series on it as
well. Once Rong's v2 is out, I can rebase the reworked Full Speed patch
and send it for you to carry in your series, or post it on top of yours,
whichever you prefer.

Thanks,
Vladyslav
