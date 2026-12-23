Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798025049;
	b=lB4rwf/YptOEz8ILv4eaWuiE7+ZvrAKC6aWCAjzny8Da0rLlDH1bKZoIZUv5pvMgQOkl
	 tGGkuUGnStV0R1anPrZDQ800JAqLUy9GVjPtdOzvHjZczJjVNOJJWlqej2FVcrssOwMfh
	 ihQdv5bNk1nMS+MHcl1qDN72ztppSS5DGF5TZYHo0jvvjX4R4EF2qfrnFirsQL06dEXyH
	 9mKOTwZmd+Mr/BsF9pgP/wdfnXvZy+vxdqHS2rrGcSHi9yo1KQmERRFGoA7TegP5GZ1vk
	 sr/6bY5qZKe1NXyd+kww+FwcGFZYK1g5YiT0Dn0GBhZeFKpH6xsYGGKKbocAIPEIVDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
	b=Y9345ST7UFALViPFoT5VA+VB5lvlJq3pQRPU5LgBtyQYtobWpCyI1+bMMPs3oUODjd+c
	 +0O8eCHDknN7qOfWRmUQ9mO392O8QZ1OpQZf2SwLVaxV+TteqHP3gM3vK4IrYDESGALtH
	 V0+6SK7NK1eS5Uohoo7tzOaz9FZhyVUQySV/bntKb45KTK6ZO5LI7m6JAmiFZFPduVKsg
	 +S/tJ2GqguAKpRkZakyDf1vZn6SkqF53qxxzida4G2YkJmOAn3V8L7CxzOoGYFV+Ft8nI
	 Vb7NQB9b13lvU7ta2cSqPGDYvUt4U88lggYV3qLTLBxXnm0W/j77tvKlAsOYUQIzBag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cj6Yk01X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA4F606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 11:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cj6Yk01X
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681ff2aeaeaso1670983d50.1
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 03:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798025048; cv=none;
        d=google.com; s=arc-20260327;
        b=Won1OsfX3gcZVgCqU0F/yLYebBpvyLIkIN2LbNMWbumox/+x30X6CngdajQzezq385
         gytE9A1OvF0tcG6Hh1onC5tfoTtAutDLcF1SYdLM6IKpudkYjwyX+ZsnEzpj+zxdfHxt
         7FInW/sFj3/U/soWDlHrI3x+gckytGGx5OVkWsRQatOMq6DRZW/ShnOhZ4NdDkQ4eTD+
         05KeSAeVJ2+w0Sek2yypxg5swewr+MfX89CesTX1/H6nY+jPKPKOP/mvFnOEAjKGkRlp
         pBkybBYxtcT+nb2GqpGOSdXZnkxTqWHr2npccC9u5TbgqLbSC5TYoPwX6GIowIYUIM9n
         MXoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
        fh=CVNHBQEejHdUnsvaHtaRZIPMeNevtdVrqKrv7+Q4OlU=;
        b=BLwEujsTCTU2Zfobkw56wt1yJSUQlElWmF7/t3ICTjUzjQx+d+8psY/Ui7y1aTxegz
         hOWLfn0Sh+jIkV5cpVAt8UzfblfkC9RRSS2tObBQ8q09/DvPyYah5xpNwoyStUcFEY4C
         veuYTpLRPxvS0R+gdgbcZK1RyIPRInSr9QhDy9oI3tJG1teBZ+tOVwGLvAZ/aEFnXv2X
         3/PXw4c9iKg7/vIaFrCXUivguY7ZISk/x1jihAQ1OlMUFiQPQMHWGIPb8a6stojTWH49
         pWAjraNLZ6mMhnVg0+vsWV2DugX2EuZGXcRXTjNoi696UFKnRappwQ+lHecPK/TVTz9/
         8Q6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025048; x=1798629848; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
        b=Cj6Yk01XaTy2DcuxQ+3Fi2hyZ9xqiOSnX592DBuNwKveFwYpQzY/twDYW6vn73bVbF
         WZDroOm3BBd68KC6GGy9o07ywaHc8Xv/DXkndIy2mww8E28LYAEMm/DGMYljgIKBxkxL
         D/wByHBrxndvZU8OzwE5Vzd/Qyj8pw4I4QPGgLd7AdPNo48mNBtPURNLmBgneSmS7qNw
         t2hOmclueCXSTgs+Gj7agQUuITKaPSPZWnjJZmeycuQUT6KYOOXCbTXZ8R0IiTNX3Ry6
         FjKXANZBqembk4E3mC3J6YkdJfjBGG54aptytWpwtLr/i14lzDT99GrDaZSvaBpoJRKC
         UwOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025048; x=1798629848;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
        b=S2t/NGPfE1/PH7xtIlqucFSdGhpg4nGE5SELxXTNtbEfkEAx83HuKGUlCBpPA7LqIa
         iWCyLS4MRSGWemaG97NhLZjgHEpNq8TbNJ+o1LYeOKBfgfi3JgKDhfUeWJxYAn+EK9d7
         ePC410RkQS44cN5FfkArBdcWM+Fbh4UyXvLo1eilBHLohXg1q2TC8x7KJOtM6G2xf4sN
         O1qlZ4is9ygLGSBjxpnkW0QfvdmjS6DpiLpqDWQTlB+zbWmc1YsHKFAa1giJjSCBzGq2
         DdXDnQ0W7F9Sih42Jc5ZXBQJnlVeqbKeA6N82JDu2VxlFqzmbNsnRlH79gAXgTrGdwZd
         hYFg==
X-Forwarded-Encrypted: i=1; AL+hErGHBy1mym9eRGhuMabW7IkXf2jtsZBkZskB3dzN/jPJP0QPqOvzdC6wYUSP8Vl/+pS5w93HV4HIBa5VHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG3+W5u2Nn0g1RrOcIAu3/3ywArLCdTSqH6r3koOAI9tHG3mTzK
	6bTrbqeLMOuJFXcuhoKuUWSCNRHfSUNszfe3QaoXDY2R87IEEKbh9XN8jCXEmM2BvdQj5iBvsZW
	JL4RcAC2WWqeY4/kzxbPLMkBliKbEPn4=
X-Gm-Gg: AZFdTZcKwV9DfDWx7IZto29RaoR9NeX+jsdxAkBVKAA6vBS/3//gNIqs74JPUGJy5B8
	XNGJYoG8coDpvWjh2NDaixsEWeVQhmNVV8NBb/jRJXxq1pNozjcmETnXl2o+x5VLzCLVS0T/wUN
	TOhu2r454Lf9PswD+iQG8yaD9vfE9hTDU3tMGFUB/tv6CWFDsbP9R8Co1iliMgvIWiToPMhbTQ5
	KaIz0mWYlx3AqB5c4Mp2Obn01oEEuvn5O2olv4vjpuIITDLdGX1F71CojLjabzganSGKLzk5UYO
	5CSjldWwlWX/MqeP7wjNIWLwuPzf6biVvWm1t7MfAHG3tOT4PNpE/KALxRwfU56seH/fxrjFqfh
	5XtDT3STFSeDqpDt6x8drQcHwO2XIq0ocq1FJiBXonJejaI+h1eaaxx45V77H9BDMqHuqzljgLl
	xDiAjK86eN1Gmce0sUTfsWszqtzmwtx8c/LihyZrVyap0=
X-Received: by 2002:a05:690e:458a:20b0:681:e818:d87e with SMTP id
 956f58d0204a3-6820eb83d0amr931306d50.83.1798025047832; Wed, 23 Dec 2026
 03:24:07 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222190603.2223-1-veghag@gmail.com> <179802181896.70096.2257902671314865134.it87@gmail.com>
In-Reply-To: <179802181896.70096.2257902671314865134.it87@gmail.com>
From: Vegard Hagen <veghag@gmail.com>
Date: Wed, 23 Dec 2026 12:23:56 +0100
X-Gm-Features: Aa3M54pRb9QSvAPoJPEwjkReO-t4d5DDHSFyv_MyVQj1YmHYp5qdOgNqIWMByNU
Message-ID: <CAP-OWdomyZW4LLne_WdbNYKMz2VSU95YMRma4KgHGwSe36XBSA@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
To: Jerome Tollet <jerome.tollet@gmail.com>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, yahoo@perenite.com, Brian Mak <brian@bmak.me>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I can repeat the same check with v2 once it's posted.

Thanks for checking. My guess is that your BIOS leaves bank 0 selected,
while the one on the ODROID-H5 leaves bank 2 selected.

It would be very helpful if you could repeat the check with v2. It also
changes when the temp*_type attributes are shown, and I can't test that
here because all sensor types are disabled on my board. All three should
still show up on yours. I will keep you on Cc.

Thank you again for taking your time to look into this.

Vegard
