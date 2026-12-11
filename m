Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009345;
	b=k4wcNwHboPyK7IepsBh1ueAJY/aN0ZwqWPHpnmRc7Lt9luBk09Czp+jqI/olwQ0cqG/i
	 WvYLsfhN/XkA84sBKxuE/hh/iV5otVbsJIh9Dw/GnwRqAT6nsAEwoQfZzaWpTJVfugdyH
	 14y50eOnsnTClDxB7OL62dgs8mSkWJOhFQBvwAMeqNCIR6RB2iyRShhGOPjU3PugOaeBX
	 z8fMtiMqlAzuVejIdo2uMGC47NHMWAzK0hDiJ0N68nMUnPQu984qh+q9kpz/wxvlKiK8C
	 fR8i322o1h6YjnJxKwIMyFT9FI9KteEkty058RbuwOLbWIHF36yRp1UgoniQeY7YnqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
	b=c/1Q+tL7PmihTBoxidu4CWF9G6Nu+s5u0ayFaBETgiZWVUWIyjrVgTOxVLc7/AMGkfdP
	 o9Cg/fdvc8Oadz+f7vNmZ1qETLpvBrj6QPfS3rBtsyflCHC9mdh2Km5MBpA7l1Q9CYGde
	 5LEss3sRM2ryX/n7Zr0E5YO1G4PgiUHIQ102s5F7Pqi7bQiKBT7sMqEIVNQXBEaqFpKj4
	 Py6QVec+KcW2aQ4rAjLiI548yRESBdisvZmbRTgox4T63CENu6slDsC25Py0H/tjg4ks5
	 4LNmKOD/na2nE8JcmQmSSV5MTKfMyFb9Sci9ZigKv4u56+pgh8Sb9ID0XLsFZ18j+Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKdpi27G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D72606A33A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 17:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D72606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKdpi27G
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so9494611fa.3
        for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 09:15:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009343; cv=none;
        d=google.com; s=arc-20260327;
        b=UDVfQ0hOgN2xJisosxgH8q28OSvRIhyB9dHIQ+089vA7Q8/1shKeVQU1y9vp8j3W4T
         7QU6wRIYSa5qqrHY9hEOVY93OCdrxAP0iH9JD/ztx1jY6kY5QEjAtuwhDCmSohd5KuZO
         I2hlpw8hNIdXBJfqwqCjVGNNQOoC7326PDJpB2vUg6atXRtW0JA9VNKzOXuZy1/vYifH
         AFXGFgaO67OfyTVXDBjohLgkUdzayb7tzd9qcjmoB6ahCyL8RIRM0ovF0i+NUzWnKb6C
         abMvjktTH889XS+FvvcNFzSOq2bcFcnUDGnvsWfOuaalXAbOLh52jEHVuAitrderAlb6
         xy+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
        fh=YVNch16Pk5rqvYoj74CmuC4o+t+ixxQyxJELKGIUJfs=;
        b=JmlWIel9JxNavzbJ6ANj+iLXZBX3zJu7PAO/wjmdrh7k0cArrTSz+FaAXJB6bhsdc8
         foFrNE9uI6PvjWtEqackRFtKU0oOlw5rC8JpDzaHw5KHv/cqfZcdOUkzmY/4QIqmgQd0
         +g71dDD4SyYzIJJJEJtjYxeS3EtzFBsaQZdi9ikoAQ4mB4SEbqmZ6O1bnn4VqDfPH8Or
         6T7yf3JSgkyJ9Wxwx9LpYpjvJ5nCkjPQC6lrGEk6qt9IAHmOTakR6Baro0Z3fMea0LXu
         W4yf2jDejqRRYNR+k4mfVdlsEbYBGm33aR8qQ1/tgYi30WM7rs0FZn+hLc+ryElGxdFr
         JrOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009343; x=1797614143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
        b=ZKdpi27GKmunVDGwPDL+Zfz3LPTQH1zIuVNQEM7VjV64dlAVt4fh76BFx8+umyc08g
         P5haGRA5FEVrcS2KXdNd3/Q/ImeqlpfRcouU2a71WOKCw1zV4gkbI4tUH8svghU9zKvS
         deHID69+YfLMPNnfvImlxNxWCLxpKg569ktzSYUf9CMOIjjmpnpsGe7B0X5zbPk4VwXy
         h9zRBcDsgFcX3kJq1Sob9FylHKW8NEL6B+/9wnInehlLzLKngzn7aWbslOcr5vK0ygNB
         +08zV3EtQYyGbMa/2H/1A3IJQymOAypuDOZLJsPtjZ/gJW5F506Bei6pVvjWB1EU3vkY
         KD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009343; x=1797614143;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
        b=Z6KGD3iueOMyaL7rdIa1u4I/iHfrXXCRD76+dfP7twsFCJldp6I2vCtm8UIwtDyWJu
         PPM+Hh4gDfSkBksbxlDR8RFg72cU1MCdIev5BUwaEhl04usPVBI6bBuKyvuvCE195FQw
         RM0CdCjBoG12uIShzvi/06jfAhJdG5CM1KkDldo6Tjkp3NE73GWecJGkcF98mkZSQt4f
         62f1Jx3vIMiG3p6BYWnIzLkC43YmMl09VlQpUZnYlARe8kbuyy2MJcTFZIq3JJIBKomO
         iouZNgeAPt/LCgtbBExb2G/gaRRfzZOmMdVy8x9hSAii6Mf7JY0Yrd8+22U3au/STKBn
         8S3g==
X-Forwarded-Encrypted: i=1; AL+hErHZH73WG/F1VA61td8cnBUbO1AxWaO583NRytGyWPAyxBsg4qinAVlyNdWsJIB+HFwnI145XWGAF/wuJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHK/5St1gcnDQa4sHACdfHjrJBpWhZy3Lj2IIR3kSDtnqqxeOK8
	A66JcLIa/+6/slcj23pl3iTcZ5vgV5N3btdptTKRxyDvvmw0YefFQNw+IG5sOGj2Bv9VcQPgTMC
	BsnXezLF8Flcqa4DYHSlOQGuqhazqag==
X-Gm-Gg: AZFdTZe/+K4f0wpLLPZDd7ryOvidnzkM36wdvBH2ptMzUsWy4M7rT1pV0xdkKTYR5YI
	ikEYOdBLVVDr3Pxcxs0tpH2IKn0SE1IetjGfH4xS1PBrHrj5sK5ZUMO5DKe+ViEfctqXrcyktxS
	W9Py7pETJloMJCHjOmDKr0yLzA+M8NPA7+SnVgSKnfn/W2gJC0WXBERvkx4plVJF1nNyqFWRBR9
	oDsWTJdj1IefIJv6/yvJSrN95/hqq2qzGhxf4/nk1/CieOZO/IZ6ipSfn8wjq27h5IN1gwVKQCA
	Q+iAPXVoFIwZD8X3l/bdNnZyOL0SoevA71+VzYxHK0r9aSJk9BafjGS7NMA7wS+gw1dwr3nmqRi
	z8kGWu32wO9Rj5AlFN3czp7AJcY3jmyrDOXBSmXJBJbg3nxN0qgic3vTjFBIPLRVkTN9y2yaPTF
	yqukCCmgVo8hf55Gb4NAfzhQncOLUJYGXab5XGB2QCjyMsbc/a
X-Received: by 2002:a05:6512:a92:b0:5c3:ad49:b8cc with SMTP id
 2adb3069b0e04-5c505531eabmr837757e87.27.1797009342979; Fri, 11 Dec 2026
 09:15:42 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
From: Ayman Bagabas <ayman.bagabas@gmail.com>
Date: Fri, 11 Dec 2026 12:15:31 -0500
X-Gm-Features: Aa3M54qyl8J5Ca8aQ_O8MvvbafSLGsM2vIsSXVc7Nbn43aZpLbdJ4fDXsueIuUY
Message-ID: <CAB3uXr4_=TzvhM+XEtAf+-YdOG0e6T_z1nHjYwULXd1sK5nV+g@mail.gmail.com>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
To: Denis Yakovlev <mfthesun@vivaldi.net>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Denis,

Thank you for introducing these changes. Could you port them to the
out-of-tree module?
https://github.com/aymanbagabas/Huawei-WMI

Best regards,
Ayman


On Thu, Dec 10, 2026 at 1:46=E2=80=AFPM Denis Yakovlev <mfthesun@vivaldi.ne=
t> wrote:
>
> This series adds support for the HONOR MagicBook Pro 16 (2024, DRA-XX)
> WMI/ACPI features in huawei-wmi:
>
> 1. Map EC touchpad toggle events (0x283 / 0x2a3) to KEY_TOUCHPAD_ON
>    and KEY_TOUCHPAD_OFF.
> 2. Register the platform::kbd_backlight LED class device (\GKBM/\SKBM)
>    with hardware-change notifications (0x2b1-0x2b4), suspend/resume
>    handling, and the stop_timeout sysfs attribute (\GKBT/\SKBT) with
>    ABI documentation.
> 3. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
> 4. Expose read-only hwmon fan speed sensors (fan1_input, fan2_input)
>    via \GFNS (0x0802).
> 5. Register platform_profile ("huawei-wmi") via \STUB (0x0E04 / 0x0F04)
>    and handle Fn+P EC events (0x2a0 / 0x2a1) via platform_profile_notify(=
).
>
> All patches were tested on HONOR MagicBook Pro 16 (2024, DRA-XX) and
> compile-tested against pdx86/for-next.
>
> Denis Yakovlev (5):
>   platform/x86: huawei-wmi: add touchpad toggle keys
>   platform/x86: huawei-wmi: add keyboard backlight LED and timeout
>   platform/x86: huawei-wmi: add refresh rate toggle key
>   platform/x86: huawei-wmi: add hwmon fan speed sensors
>   platform/x86: huawei-wmi: add platform_profile support
>
>  .../testing/sysfs-class-led-driver-huawei-wmi |   8 +
>  drivers/platform/x86/Kconfig                  |   2 +
>  drivers/platform/x86/huawei-wmi.c             | 386 ++++++++++++++++++
>  3 files changed, 396 insertions(+)
>  create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huaw=
ei-wmi
>
> --
> 2.53.0
>
