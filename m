Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547307;
	b=XFvT9el2dM9QbnhukkEhey3VVbvXnWpYgDCOYaXCHl9eOMd6ascDk8LgN/PodEbYkjkC
	 7AQre/jCWpUj8l1Y0QR/MK7w7TiL5mipdJ1/I/5q025fHEwrptmUHKZFpOpHKMFIzDjfZ
	 zOtAyZZj6Y78e8fC4WIheI4MOByZ293CzbZyxVpzr87clieiHYEzUg51XIsWlcYj34dsQ
	 fBdRLHgx6pm6qeK1uMTuR32dY/whTLohIJXa2iyLOKFtPOUfNn840h7OvKCOmWfLk6N0T
	 EO0ZnHao5gBYTPaQLfyJjh32+gcoKyA/LpKZNnplWsS+H7st+wQVnW8OCMtwMzPlyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R0kE6AC7zH906mTt2Xi8wFQsS9g4v3ykxgoQPEYosa4=;
	b=q37an/slKOi30BausBeY4Y+tki0lJSxaFcfH9pwbNtymqmqss6ZEAMJQS0NimOTpTiUl
	 GAuAL6XfExyP9BZ/OA6S9gwXtKQrpSx5eCsPCvQ2rgV0FK8brgrQ9CpF/gfD9axfYtIf4
	 rqzzhCDQIucK+4tGrNZMRZWMPV7YWp52d3bgIPriIrw2bO74YEEtteFNQmtkqZpglWHnz
	 OyXOzmyT///d85u8oh8Ek1LMf2uE9hdtM7BHB6GJR1rKUxZuINWQdi0EGkRqqqMxqoGMF
	 JkdPq6hpSPrr1TM6WMWO8kHA+JcbkfcEHVtilUBK/0G+7K7BqYnT2G0ED23deLST4aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVKkl1AC;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A024D606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 22:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A024D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVKkl1AC
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso989465f8f.0
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 14:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797547305; x=1798152105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R0kE6AC7zH906mTt2Xi8wFQsS9g4v3ykxgoQPEYosa4=;
        b=uVKkl1ACsa9SU6wWnunpqjvaoWTQSwz+OcD6BGRFSI6Gk9Y4FE9lE70qFy55f59bsb
         nJag0ML7gos3rHQH3gCRTU/PEB9Yu5TnKO0CXM4zB2oEZeQh3Rw1xWJzwE1ihzxTY2D2
         dwFS1XtMXe34e1OclJ8JUDuiHcE1RQwB5KubnoAh764zgEj1GcyLKnP2uY3bYlpXbkb/
         zSggWudI9lujm84Ud7IPvLnuQViF/eFpjOyQTl57F0rNZ+D1i/eCwdkZ3Ntv+mMxx1NE
         4+aQEDjQL7+NZLadWpfylSCy4dRE4Df3D8QeifMdhT4L+JUDQtdTATrwA5+9EBQGpYnz
         OY2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547305; x=1798152105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R0kE6AC7zH906mTt2Xi8wFQsS9g4v3ykxgoQPEYosa4=;
        b=H9O9dSHxU4asS9HEwMC9ZcbrZyAbMw2/6hQ/cH+AyjVNH7tqvxnBNjpuDksN8BL62T
         e1Qnp2u2e9oC/1+0iY/awT371S9MC4vg1h/s/DQSWi4tAATEHvZiPopeCG7nHnBbyyal
         GjHYf+dnF0grRF5Mr9csGAA30jXq9C5RBTwf+1rVoRgPrt1oWkwYLsxjdBnXKnmHUcqX
         LN2fSeR4XTU2MeITs4mbbCbLo4LHQBB/6KgkSTkSogWagVYb1sH1GomYsx1dd4rWp6ri
         nVfvSlnIfj252UDDF2/p4fAr67iGz0hFO++J2rjeY/mkeHOvfnHxAqA6A8BGtI6oZtwo
         +uLQ==
X-Gm-Message-State: AB4q+uHUqQ8XBA9Y7J9IUphto2rJNqBlJVQgIQJD6Hy0iXuCi5uKA/5K
	OWyyotWtosAcko9rzzP4fiAMUWBkK+NjFOWgIxfNreyZ6xeIHNGq7MXKe4TQp+gHHfk=
X-Gm-Gg: AZFdTZf2fChbVKPi/+wgjxurm/nPRor2C7h/YlRw9ppyu9cbqv3F4fAj4XfnD+H5TPP
	Ub2y2L2ypZcUBwD1b7MBViSJEtrvtcRtvdRHMD03pMi8TilbAFaf8XucE1LC/ZTfiNTSGOk18X8
	0J/etboIUZba4x767+7dSly/ZMVOX8fJ2mRmfVGCXkf4BeitJMDFZy1yfR0rY+opLwf3Kg+6GmZ
	9IqfXV5SBrWxHzuV1HXZlFg7D9i3HVXiL6AcaX+bIE3t5I0JPpG4WvU9sNFt5q7YruteYvTAOGP
	Ua7gOluyCtShsghkwXoU5TqtTCoEH9aDsxTPYFjuKzdddOifDx6h78f6+LYaqDqar4QPwem13zv
	hWw+wMk0VC9BifmShRtkGpxmoGLh8jPs7Z0jU7k65i1/ZJPsmW4QzgeCTJQx+vfItjfyixLVyyw
	ydcsld/CqYN6cBGIrXCo0KM1LZiPRrBYmgnCf0sEyYOI7GmItasHF+HcF+2qS5yvQDsxIvoS+tH
	iD53wilDDtV586ukyVq6SNW947bXC0ua22nWM6YRjKuElq1GVy69roX0nRMgWo9b93ik6tsjJVT
	HANjYy5cgVGP433Rcp4Bd+avmcm67e4tLTRamm0+foFa7pPT5wu5QwiMaf4N+jqVOYknUYHbaZw
	1x+w4BGbsTIHtdZ8oWZKuCvKMK1Sak3E=
X-Received: by 2002:a05:600c:4e86:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bd9df44f36mr64444795e9.4.1797547304823;
        Thu, 17 Dec 2026 14:41:44 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36c77eesm7977645e9.1.2026.12.17.14.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:41:44 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: Re: with_info conversions of small I2C drivers, tested on i2c-stub only?
Date: Thu, 17 Dec 2026 22:41:43 +0000
Message-ID: <20261217224143.408242-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <b3513b82-e8ba-45d7-9f78-dd490ac61597@roeck-us.net>
References: <b3513b82-e8ba-45d7-9f78-dd490ac61597@roeck-us.net>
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

On 12/17/26 14:07, Guenter Roeck wrote:
> I have been using git@github.com:groeck/module-tests.git for similar tests,
> and I'd definitely accept code which is tested that way.

Thanks. There was no lm73 script, so I wrote one and ran module-test.sh
in QEMU on the old and new driver. Both pass. I'll send the lm73 patch
shortly and can send the script too if you want it in the repo.

Two things I hit running it from a fresh clone:

- src/getval.c isn't in the repo (.gitignore has *.c), so the build
  step fails.
- load_i2c_stub() greps /sys/class/i2c-dev/*/name for the stub. With
  only one adapter grep doesn't print the file name and the bus number
  comes out empty. grep -H fixes it.

> A better approach would be to convert a datasheet into markdown,
> have an AI agent implement a qemu emulation, convert the driver,
> and test the converted driver within qemu using test code also written
> by AI.

I have a claude pro account, which I have avoided using for this so far.
Given the Documentation/process/coding-assistants.rst docs and your
comment about AI, are you happy for me to use my subscription to aid in
these patches and setting up the test harnesses, as long as the same due
diligence is followed as I would if I was hand writing everything?

All code would still be reviewed and tested, as I subscribe to "whoever
tells the AI what to do, is responsible for what it does in the same way
they would be if they wrote it themselves".

Lastly, while the rst does not say that attribution to the AI should be
made, do you as the maintainer require/expect/want it?

Thanks,
Darren
