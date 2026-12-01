Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133212;
	b=PiMwpSKUUZEz0guoYJfi3N0PMMe3uobF0Bck19JHWZM0FKg/rVP6nCtreMHWazHk/6Ip
	 O0HmAkFPlZiot4QT2lxljJTHpNsQpTLv1wi/V2YTuFN+QyjPT+luLQxSsM9WiNxEzzB4l
	 Ce+6Kv7gE/u8q4b1gugkh377e8JPaE4lrRXQR7TUWRwxSpb3okjvjpZ8B/kcUIillpFw2
	 3W/mm76JTTulauP/yys2dRJ0bDZyfPZGxWj6tkmaq2lzRrVV0klh06ryyTynO21tqkXW3
	 olCMMjmuSwoh/uVQxZ9efvmKtzSSQxMKN+dg6NcBg/UGcljsrccwGV2wKquKI5qSBSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133212;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=g7/Y7pXEC0d4ppKDyFWO0OVA8AHxQi78TUsAue+oD8o=;
	b=n80eLMFWgNqSCgi9qVKxmzonX81R5pDwZtmrB9gIOP4lRaIkaSoyi9Sfxbiv0d9ZKAhk
	 lK/bn5NSCmIrK/9ehaxgEUno/OoEaXmurVgfHA/UFxXXy8h/8fhzUkHTGu+UiWKY3DmQZ
	 vPFqIfcbwBYgOvhH50bnGEPZ1mYfhzP9GUQ41S3Acq4lhfYKhp8AtjNlXqRk4joI8nvzK
	 yfbTJzPoi7N6ocWaSKWsn7izlqLEn+3Fb7It1BM0cJr648KhjXQKp4NpNlTdWhQ+1TXkV
	 1AVRU28txVTXYj42+U8nWR8kDg4G3oaoadBVpRqzWFz4H7XLGWVe66RakHyJw56EmtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=FdY961Ym;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DA7606A31A
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 13:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1DA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=FdY961Ym
DKIM2-Signature:  i=1; m=1; t=1796133209;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:DYFs/7zcA9x/3mmBdDzR5a2QNP0R
   VQcrEzr0Gdw/jcaB7+zlgIyjugBVOmW2Lr+WFI11fvCJ+bq6p4zAsd3oiMJkbUh9tlOnKBeHMI/
   KhcKV6pl6qDzJ8nqxAszdDgOWM1etRLDD8r3DOk0t7KxQX//BrKAGP6XJMqaiAroMxUxyJfayVW
   3/MQ07BTcNKltp8hClbt217JsXJwA1IvMOiI9aU6BhQsauuOjwUMFQewuZIwg/5dkNwY8rhpjDg
   5Nk5pvdiPrBlU5uOMvTQ2vd21qnADr8+CyUcgRMDgUoGZ5kKk/IsnlWG6UOpqWDtAkhihAV3Lav
   EHJcAkB03J3pTg==;
Message-Instance:  m=1;
 h=sha256:
   VD3MwcBr2gUQwzId1l6TLZViXQ0u3UqqNAJ9j9crO6Y=:
   g7/Y7pXEC0d4ppKDyFWO0OVA8AHxQi78TUsAue+oD8o=,
  sha512:
   XhdZ/HSUfbuGKDdnEtAvPifLmdpHnZNFet17WmoGyMyZMxeFemGzcZ6C6yQ59i2iL818ccAr0keYYJEUrTUWVg==:
   78uR04VTLWhGq6QnuMNDfu+fiFK7ErgAjYg00PKMj9dvtCE8K4KSjs79dhuAIoWmebrIUsrNCowUVK2siVF7EQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796133186; x=1796737986; i=wahrenst@gmx.net;
	bh=g7/Y7pXEC0d4ppKDyFWO0OVA8AHxQi78TUsAue+oD8o=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=FdY961Ym0A85P1LH7QICm2jIYTZFwf4HJy2u8G1GcHvWQZuTV04DtSQRVoPAU5+I
	 qWDMQpx3eenShmE5n3egJu1gafnhtpxdhj5oM7QhYL47EC1hxuJ2MYW18UQV6QqM3
	 H26V60VQS+VesWHnZMdmz8XLCpoaR0GU/4coU2L18LFUZs8HgL2wR1aFb3/jk/FhX
	 UCH/qcl30c/T9AHyhpF+yaQ/zLTlbwbOimejZrw2zINKP/50NTyRSLO0tjXxTbZ3F
	 smnE5oI8l2zHNaVPK1hRtnD8YHcbx9nTwroRLh0PgqB+yV4zOUUPeKztpCZB9uR6Z
	 0KqP3OC/mXtP1fEAAg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MKKUv-1xmMNK47Dj-00Wv0G; Tue, 01
 Dec 2026 14:53:06 +0100
Message-ID: <bf57f3db-83e6-4f54-a401-62ce9f92e386@gmx.net>
Date: Tue, 1 Dec 2026 14:53:02 +0100
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/3] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
To: Sander Speetjens <sander.speetjens@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
References: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
 <20261201-hwmon-da9091-v6-2-3e08054ea066@gmail.com>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261201-hwmon-da9091-v6-2-3e08054ea066@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:tbQBqSSo/XsN+xBCcD/grHJXnk6yXbX9faG945I//VX81YC6YXl
 euX0vNtu/+gHfe+yVYj2u04kZnhUBjRR/MeZ1/k9DiApuCDFeJKqymTjCwv3Dwo/C0fhkwP
 HYHYpBrqU/z9IkPos+5y1GZ4CujDxCIReJ3CcSPdfCfsZTXSEFnxPoR4HRUlpvCvYQWe3Fr
 YwtV19AIKKkdd4VSlswiQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:y1lANXJDj1A=;iCBuSHwKkHGZeVS+q/f/ByrSSw+
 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
 ==

Am 01.12.26 um 14:49 schrieb Sander Speetjens:
> Register the raspberrypi-pmic-hwmon platform device
> on BCM2712-based Raspberry Pi 5 systems,
> including the BCM2712 D0 revision.
>
> Store the registered device in the firmware state
> and unregister it during driver removal
> to ensure proper resource cleanup.
>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
