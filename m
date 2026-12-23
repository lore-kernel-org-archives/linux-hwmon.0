Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798025039;
	b=KAu3G0W4k/f6/Mlo7yiDUOHsU65SZrT8z2wZofr5kDBDW+7z5GM/sCxpOu05syPhOIfF
	 AbCYc9M1/AIxpMRZFNPdjcFCdXG+z6WFC1WNyAwPGuag2msWPfS5iPdQwLCxijwIClTBX
	 66vTVU01sH0K2sTxI28mwWntgGCcvJvmoppwpzN6q1r+UvcWQfIx4h4GcbZCP1INvAcH6
	 tq2fMPIPFpncRodj2M/0uxko6+SvX1Io566+IE8ch6gYEamGlgNg8Un0XGTrXzQbZ0KJO
	 1cVf2pxtfOtJqgg0E82IGmG2mf3FWrqLCGaAb7tQmobOFnQ2SjQKNps2Ajx/M/ADMuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
	b=oXx+FqXOuaiRLr4spahcSo6737vsJjZ57AADGkKSqUDKQyM0JCn8FyBOt1gaK21HqOhl
	 wCyf+PkkM9veop+qCZqc+Ath1G5BTBdp7zAeA75LPwteCLalY1MgngqrYqJkghJu4Iww6
	 8pgAGNLCzO2Uorhf7cIqqcFM9K6YXfB3rW+9eu8UlrjM9QafzCQ+QVoeVIj/fDaewiYjQ
	 qXsdNpbNvWbbwa1+NPGmCh6L5UYcyw6LGvZear6k1/hD4YRwswOph6w1SPcksHrTKROmX
	 1Z6oSETFenZ4lAX/CnQQhFtbqqxyveUdafU7YcLRjf1+82xxsBIvMGG2SaZZcu1xg4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEUtMtu5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD83606A685
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD83606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEUtMtu5
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-681fc996204so1631015d50.0
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 03:23:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798025037; cv=none;
        d=google.com; s=arc-20260327;
        b=NVeETgOxmOSjW/WDaVHh5snbHxbp/D4VR6QPIe216K2IzV2DuIjHwoJSBQgqrZJxsp
         t+I7yZZPaQb0P0EZtKHc3ovPLNMtahTDCUxQ8vNYZePtidusHPnTajo4g+hRMQxKnZUA
         ZCy41LxHqC64Hn9w7ErdCk7Vs69PuxezxefyBqusZ5+r1ZE/lgixuGzLnVt/xWM3oAr/
         tVTGhfmpF0LF4WC1IqU0iP5ST8W00qGuy7n3TWZ/mM0hHqtPkE+qm44f+VXgAKXgA6WR
         1TwbuGJdM4XdO9F2pENAqPWnOsbZTWQHr6s2yEDGzL8U0DbgOG5Hl6L1QoLl2GCkcRPR
         aKsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
        fh=VaSO+SbIt/j1qLWTwwextI7oBTg8rsXGkEke8Tv9CiY=;
        b=i9cDU+m2NAGoLHmcmSI6rLmeSHNL7nXiHNMpc3D2TJVJOXjREYyAS7T4yOJSdxl9a2
         e9mRtzRkDGxeQQMPxzTtdEyhuuTt/0DChIod8bsD6cXJwMhV3w/qrmWeNW1kwgNfHKxh
         z6FRU3AHnC0PmzsQY13gnWPqEzu++4+UHwb8dDENzCth8ejlWxqP0CC76l/qctUMZtlN
         0pB6hlmXCCU0cIO7KCjRBTEJYtbeH6kYba06dXNx2fYci/LrjsiORfXXuBl0tpQsw4GZ
         NNTiW5FyLbGIb9cK+NorJuKoQBNBM+W8O4mFkEC03mCyeg2LbVv5a6PRgRcnUFDXYvXA
         MSpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025037; x=1798629837; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
        b=OEUtMtu5zoFWM88TjWEZk9Q8lyvPm3rQt2s8Vl+CtfpRhWPhcAEFWwMOK0Ck+hPHws
         KW6GD+2wX+zCOMPdDI3iz39fnDCk2J+4X2+XMUQcArlDHK6hKRL8qpP0VV+aL1Trngn8
         HTkuVB1Hvy6uVRjkfchjfBcgEJ51TJwGddOon6H0rT8ngHyqA4B0RGzppXq/6FN0LK2+
         oT1BlwRjOe+tg2PUwttNaBlTB9aV5kL3n+cqfGesw1QK9676JErrl833MoL21OfOrCVa
         aKEfHbGoptD5VW1tfaljVa6zYIyilywpQ32uppgEX3ya4f+O0EgPtIyvLw/s3MQJHaxD
         zmuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025037; x=1798629837;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
        b=jkmpAdv4B0H54RzLzpQHfvxL2bm5Dcr1lXQWw5wAFFwoWGAbBTa3tOEoTVAX0pNUQ8
         rU1i0mMS28+qF64fqfbfVfmbcIeDrF6EOksB1oYjMvRRRHd4QKKJDcwjF6M/SUMfSfxM
         q+BsyQJOmUxJeqas5gRTvKCjC43PyNpsX9k/8/aP2DyU6jxOImgRWjtRmUbLNDHYzGSI
         T4ifMC4UqQDTV+rIe0W5sNWT02tvJZgL310eYrDzEIvi9GZmR7di4fqBzXTco8qrodXB
         NX0ncAgnXYeB7HZShH4iBW7cfZDEpNETXr17xR6p0PRKqI41/KbtQGUZGtkBGhvcmU4M
         J0uw==
X-Forwarded-Encrypted: i=1; AL+hErF4W7qdNfq6tHW+j4Mi64xOsQpI0R8E1TsP21pAl2qpFQp0IjfZ5a7kp8VKluTAA9KD3/DM4ATaMW2JlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQcSKBjfCbMU1gP96afF8LwZhiNrOP0ViBTsryRhoFX76P6ouD
	ZG8LH34o+CxuF+i0Bl9xK7kMwZsWdnK26lDnOSJyREu6UfZmhrxo116SzObkQfJIdPVuMX3USvA
	0KCRqP7l8+vIzyKzNxEyTMvlYPhCabJY=
X-Gm-Gg: AZFdTZeJGBA2benJH7y80PYothweUv8RYdL2n7lOOOTfn783zXZoHHtdKLKb2gFlAf/
	jiBH6sAlEseRbR6NbJ8FzaDTJfCNI7JmiI5PRiZLnBJvbgXzEyWzHYNxvMJorvvl23ZBG3gZ0/S
	oD8pUv3GvbwqBi78czq0QRdxXugewcI/h3f145Hfnd05XrIowpZv19QfLEsCS1GKECUQwoTg456
	5hxQ+ZbOldYL+THgrM9QKeKpEMityFSannMjdi/gzfLi1KNgSohtXeAtgKqpRy1cQ2wX/91skEH
	W+JbiHRv/9JGzCYS9DtzVZYDCjLXx9wkZE7gPqCLJqbr+TGTxxp60DNMN3wExa7TIX9674SHf/n
	vf/arrJ7tQdD6LirMvnYsWMB0ddsfGcLdcyTypmOcSEZmrQsXfmOkWtjZT5H0Q4e0oSvbvgB/7r
	66E7eKMcORj9d5YccKmmHUqkQFOE1Hh/RyX0S2cVb8+Kt0O7m9ddoYRdBQYOgRH0re
X-Received: by 2002:a05:690e:1407:b0:682:242b:afe1 with SMTP id
 956f58d0204a3-682242bb101mr367669d50.5.1798025037646; Wed, 23 Dec 2026
 03:23:57 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222190603.2223-1-veghag@gmail.com> <9ad39d69-5e3e-40af-bd47-3173dd44a993@bmak.me>
In-Reply-To: <9ad39d69-5e3e-40af-bd47-3173dd44a993@bmak.me>
From: Vegard Hagen <veghag@gmail.com>
Date: Wed, 23 Dec 2026 12:23:46 +0100
X-Gm-Features: Aa3M54oFTzfd3zyU-qm0bifcSm9u4V1nziXyfjupzFnFfBDIpXEgZFsH1ZKAkrI
Message-ID: <CAP-OWdpoN9yaCEfjpBfOZ-FNRQw1YC03bHeKcU62btA4zF0U1A@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
To: Brian Mak <brian@bmak.me>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, yahoo@perenite.com, jerome.tollet@gmail.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I don't think this is quite correct. Coreboot's superiotool says that
> for this chip (according to the non-public spec), the bank selection
> mask should only be for bits 5-6 [1] (0x60). If that works for you, I
> would change to that.

Thanks, you are right. I don't have the datasheet, so I took bits 7:5
from the out-of-tree driver.

I tested 0x60 here and it works, so I will use it in v2.

Vegard
