Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796540446;
	b=kaeU/ZnMLjNUpie/bpqivkdsb71zxiGpcac/nfEjx6K+3uSbWasIq+TSQI8ofbXQqeVw
	 bKIQ+o9zrMgeRhVzTS9FJMD3hF3naQRSMe0V9dPBQSVb+CdrYxMNAqNVQhzrqj6IeT31I
	 yNB5KO2PIwWq9CuRhMZj/K1Qj0SU2659R80WMubUOngFNzN5jyoqLevXFo2X/y0pvPBxt
	 S/oU6r8Ikc+MPbdj41G3jngrh3hJnufEpwl31MJ3qt3Weo7/nWFf+FnYVp0yAJRxSPR7P
	 +sInVwGpK4V/3mbUhVl+Lv+r0lGd59NeNJM+rcU7w3m16BAMk3xQwa7R2m0E5y8vVrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
	b=oC0A6hQHvwbBofJL/MqOhHSIOjdIQNnxjmiq2wvBgc8kV+NhdRb309GvOAy4rbjZcJ29
	 /Ek2wKBR26dGcmlT9vOeNFFdYKpnLqP9ksHZ8a0q52TyDRBQhDgxdh8aFy4Qrlg/9Isnc
	 yDggMEa8gr09X0gkbkxai+KAbDS1fLlWv9OgppoUr/VvYRwe5IAouUOhep/EKYJ7UTV+D
	 Afa4ZPWHskWbqFlN+iq3OwwrHD97AkhAqZzJxEEE9HCZGmacoxupTZuLjcAbQT0zXoSHu
	 n7XqTHQ4MVHAgUibwyoq7xXxsq5BOg5SutMKUAdDGktWph1jJv04+iwhxhsOt4pZSvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzt4wLSz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAA2606A322
	for <linux-hwmon@vger.kernel.org>; Sun,  6 Dec 2026 07:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzt4wLSz
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c527383d51eso222078366b.0
        for <linux-hwmon@vger.kernel.org>; Sat, 05 Dec 2026 23:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796540444; cv=none;
        d=google.com; s=arc-20260327;
        b=iE4zyl1ipDX7QmEbVt9ovmF1RSZQcfcCvCCeWleMvWGghF2v35WO34jzt93Nk+//+H
         UmupN8F4lyfnRLQVIV79ijM2njYirGBdrAF7cPTDCVS2RcX3mAMb2x+I90zvN0LZQJA7
         0p6McwG0B4vK/phmvkpO3mfs0l959aG+FSih0hO2zfGnSiOsQ9THrGq6O0D8DeO77ztz
         bdeUVc5YX6t3c+xmOe3s18bJXtEilybZB36JEfyU2RujwiQYKTCU5W0CXQRpev1+apvu
         aJxFN/apaHg3tIPB7o6hlv1SKS6w/JsmvMbjF6f2SDcCXvIV88u6xpf3Pk1Glze6WIBg
         j8xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        fh=49fANs9dJ4IEeE9gnAYjkxKcoPhRDGmdg9P8lH8wRVQ=;
        b=sg9qdHqAPzepN16K2qEFlzLoho8xKbxkpbAu4Pdnn2gxe19s4C1BKi+DFx6xIWNEIB
         e0d7BazysPPce61DJa/5qKx1bMNOydSh/ijANrGgZQNIXvcjB0T/bF/83LB02MLR8l82
         yaacKcNE2B/d15bPcfqbueNXSfY48KwkTgTRvH0nw0p6B+FREZCqLxJiXzQcm7ZWk8UQ
         xY4lPW+/HqxZ26LlpqMxyiD0p1R2SeCPb6GJR43W3GAE/S5eo76R7z9IaqFoI9hl07Pa
         yJ60KSD26W3t0yrVpHVMxUDwdouqCWIQoB6vky/bVIFHKqQEYKybgD6nhfOVgPomXWPF
         IS7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540444; x=1797145244; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        b=Hzt4wLSzhcFf1snG+/og9a7svUhjsG8GRTq/ypaMLbB9Y2DOwKZ0ZRGO3qiCLoX+s7
         c6VhXfRBReOIyvKq/H3F0TN17rl4KvGEI9oZa1tWcwmojn2EpK/0MCmuD5ycY4nN0uZ0
         BcSPBlHJVASfXaR3KujyjA4MyF+RaXcKMVZtI7fXhCyyKtIp4VkU3zAOByDDuKdrG61L
         QwGJG8g+l0WsOp47uQBDqdoQPcVGtxA/KekVVkJjlHPym5uXmVfhA5PoBrEBZZk2QBHD
         vly/Tjhshut2JoEk05In6d5+88ZFbBbqizBvTnIcihAXj1Va1Xm2QncgprA6cWU60wh9
         w3gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540444; x=1797145244;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        b=McosK+Yt/6Hvva64tzsQYbDSw7qfE6q6fest2VNGF++P3vmCz6d3/PFkWQ3f2IXDHQ
         SIaTFgEzmdhqARGeFRrOWmRDd6C3eQua3819ANxmpt4zpAGrz8w0IfJr6WjMElP1EZ/Q
         WIcmS7kwvuo/af2P1960HP3MUtKDEQcMb/9XTepgk24NvoWSAagDt6sxFfpAvL79Qm0g
         PRZMmgQxcyBjIP8sNMJJW1rWMi9ea8LmXMA51b3rn7l3OLNEXLh1CXcdNQuFAaafafvt
         OaQRPgmoCtWSr33iP8r9xJxdP7c7FcNyA+cAfXHAzkzuiigzvd/lWj8KRN9ydtfHzBkg
         NcgQ==
X-Forwarded-Encrypted: i=1; AL+hErF8CFcXxRxRmAK630SxKxKcHU1QcUcdAP2RtUGhK41g5od5Q63aJkHVVsO7JWD0MBjRY3AVUh5ffSiEAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEEq233AaiHeBimphARcnUz9RAmrrsf2qvp7cD7D+bBTe//nQsT
	jI6Gk4wlWM0OAx6a3TSn8WO03KnyPSt/iRkqSxC2mppD58suaCUJ+OJJdUcouVaLzl3IW8gqNfF
	J58mDG3Uj5KDcB3SyPtvOXyoslZe4zYU=
X-Gm-Gg: AZFdTZdN8ZsxnizvonQvgMImgpiguKUQPK6Lm9C2pDhTEMfa7Cecpy/cl4rfWoWEDf6
	tcTakH/YvxwQDvgyu0VFY/XTmgL+aqGds2mzEKPUGnf/En9WWIGopi9rGFUjAPfhp6VVCnD+T9W
	HRp0z4AdONpPbnDOt7Bu9t1XCtYYcUSoh2OlmitEGOhCv9PlUVYhNcXGiTRhZ5maKsjeGzChdHp
	BLfrFtU6P+ja19wIX//B+rwx5231uDIuK+gqjRMdRpCbgXJQ5YBtiomFOkV+8UveLVPG5vQXdLj
	bPFS7fWb5f9GUDF/sTiSts4CdwtgzDFneioWdQx4N+QbZMTAxyqVWvq2tjabPDm6JEnBi2dhm9m
	CNnquk2Wn/hCbKFgurFA58PixIwfMbZVGXi0=
X-Received: by 2002:a17:906:9fd1:b0:c52:58b1:aae4 with SMTP id
 a640c23a62f3a-c5258b1ab7amr519571866b.21.1796540443456; Sat, 05 Dec 2026
 23:00:43 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sun, 6 Dec 2026 08:00:00 +0100
X-Gm-Features: Aa3M54rdb7MBrTK4f1CogygxdXq-0VsJTZ1fpuc735jcnrpDeqRbb4X4f2N5NTI
Message-ID: <CAAOJLPG=ryGbG-78Vxf=PeQmX3v2fGr1Hmr29iNn7oHyi0hjpg@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Florian,

 > This patch is making changes in a non-hwmon include file, so I can
 > not apply it, or at least not without an Acked-by: from a maintainer.
 > Assuming it will be applied through some other tree,
 > Acked-by: Guenter Roeck <linux@roeck-us.net>
Guenter has Acked the hwmon portions but noted that the series also
touches the non-hwmon raspberrypi-firmware header, so he prefers not
to take it without an Ack (or for it to go through another tree)

Stefan Wahren has already Reviewed-by the later patches (2/3 and 3/3).

The series is already based on your broadcom/stblinux tree. Would you
prefer to take the firmware property tag patch (and possibly the
whole series) into your tree? That seems the cleanest route.

Thanks,
Sander Speetjens
