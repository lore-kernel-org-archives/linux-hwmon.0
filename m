Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133531;
	b=SdhU5HBuP2epcAgOZFc+1rtHnPy686Kmh0lERVFOq7TRo5DWgTnZWI8iJjMpuGQNZysp
	 CmBafxjg0Gn8TImv3ExWmmvuI4kCO0jMQl2VTbJt0PpzbNyRwOF+b3XTI5H9qkGO0RhcI
	 tb+PTavvm/Rcs8/6DUFhl7QUmpgZ8ASQ9gGbxPsxvFYNhpAERBgv2IX6eZ4udeOGN6Bl1
	 cYmXqF97kW1ZdZyYyUV7G4Jni2o32Zz6MskL8bUlQgHkye/0+Rjef8FawmjiJYnLf3Gd5
	 obZ2GFV8epFlGf+DHKuNMULAYOdvCWtCduL02DIzZAHuRYlndqx5B3WzYlOH53qZw5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133531;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=m8d78PgjbVoTYz1LKzZFJa6k92jbOSCbW34MhRm54GA=;
	b=WnzbXyh14XAJ4lJecZPH1+lMrnu27ka7Y4MCyQzZfiXK/4QRa+y0guqx74GTokvHhDRS
	 ylrnr9KURaCMtf2l5BZiEI2Rm1Ma0EhAP9Y+dPGXUPtqYq0hyAOsHHQMNxf9U5Ev/dqbi
	 8lapcaq31QuY10Og/DjwRfpsl2XvEwY7HTpLigvc8wFmh2OKQ81PYDR/K6ZHYG3x8JK4C
	 SRPyLIDHH31r8zvGaOJw0CBzWW/wFB1kHqt8ufcFdcq91rDFG2rzJ79FyFDhgZ4LOyojp
	 fEaixkUd7u1umy3tMEE9EeC3NXB6eke8GE1bwrPTFmkoyJ9CuxDPOq8JTADnEp5ibEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=itdwLZMU;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2E8606A31A
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 13:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=itdwLZMU
DKIM2-Signature:  i=1; m=1; t=1796133528;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:cboa7sGtcXmdrjEk0idfp3SxNKmm
   TKf2Bpm+3Pc+9VB4SeoeN7JBDUVLhp67Azuu0IZ42Wd9okT/ap4yGDZAC4LYViE5zAxpyF5mPw1
   ohDJFEaz/5G33pqAK+QQP9v9GlXwxI+eh0ZhTfdgVgqaMmTGFeKiVAVLPniWZmH7FdLHxhtXm8y
   9152ZhZw5/Il6H9pG3VN/Lu7d5kfUVI8WnN9gc8loNEUjpXWfgd9hGxxgr93iLjUkp1zV/886zB
   6z28KieWWSBpH4Xkj3JpNQtDhX6eDwPOn6Gvd39trHhZpTcf3LHx/8+MGFyT1KCjR8vy2x7K/mL
   0DXiYnteoVzLHg==;
Message-Instance:  m=1;
 h=sha256:
   XD9Nkxsr7t8hOcwGkZ2dv4u7zCpf5eIKLYGaXk/Zzjs=:
   ifqyzBFQPiUU/Q3Dr2EoIz/sFdG8WE4tMEFklr+JGU4=,
  sha512:
   d2Eqa+PEMEFvmLTA25yKqioXZKc/Apt9LJNFC88dh7uUCNNQCJ+r+/FmYPbTlmb2ds8isKPOn3mVL9w/MFaGgg==:
   Wp8njLcPXfanSn32wZpgcFNdvXrL0qoCXsldyqF2giE8trZBeWk5SUC8g38AqKtrYNITwXtHhyASsCpRn/nLJg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796133499; x=1796738299; i=wahrenst@gmx.net;
	bh=m8d78PgjbVoTYz1LKzZFJa6k92jbOSCbW34MhRm54GA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=itdwLZMUNybW0oZwpc2lBNWGypO1rCqd6WawRXNtJ7KEFWsULxjOfTK+SyrTq5mA
	 egiUmhoEdwCKh0yD3fIlE9oXYxYdNAVx7S/1gdFzSZg4GvDYkAfuNI6svRgc08QKE
	 IZjsmCkfwbOKQeG9hXSEUl1pQ4+JeSsIwZ4A5iylqJ35c1unqvkfbQpU5vQeeuZcj
	 thQT2xHNkSwrwMcaDJ33bkFT4BVTXKCxURUNqN37vLRHCS/5pdOnRlcJV/u0GxZHy
	 OOrFcjBiN53x1crNOEEKDtmIrBo/7BAbKi3bvKmegDkQV3aHtejqVSUE1OqQG9EpK
	 tg3oZrNL/MK4BLtWRA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MDQiS-1xfZtv3Gb8-008U4n; Tue, 01
 Dec 2026 14:58:18 +0100
Message-ID: <bc2c3744-237c-4107-87e9-0f6c4fbd85fa@gmx.net>
Date: Tue, 1 Dec 2026 14:58:04 +0100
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
Subject: Re: [PATCH v6 3/3] hwmon: add Raspberry Pi PMIC driver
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
 <20261201-hwmon-da9091-v6-3-3e08054ea066@gmail.com>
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
In-Reply-To: <20261201-hwmon-da9091-v6-3-3e08054ea066@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:dH/yr3Bzd8VLN3nR8D5hEavwaqIADv+Q3U+MoFGyFLZdgXxgmmD
 lmXD+JwqCURBah/LSIFqofzNnpa589JpUsSHilepvNTivHxWAsxBzO3+J4yM8FbzvRhgtBK
 EM84JXtpLdJEJMsKHYTMcMJUclf7j+UPV8wiutn77LWSPwFZAj41Iohz3oXTkiEHPZu+N5r
 UcL/MyrVjkUulcGuvDARA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:VzMi/n+R6r4=;CiXVlVOf4D72rota/yAg91Utuqv
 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
 fJ2ikcsVUNij9MnRX58rU=

Am 01.12.26 um 14:49 schrieb Sander Speetjens:
> Add a hwmon driver for the PMIC found on the Raspberry Pi 5.
> The PMIC exposes voltages, currents and temperatures exclusively
> through the VideoCore firmware mailbox interface (property
> 0x0003009f).
>
> Requires a sufficiently recent Raspberry Pi firmware that
> implements the structured PMIC ADC property.
>
> The driver:
> - is instantiated at runtime by the raspberrypi-firmware driver
>    (same pattern as the Pi 5 RTC driver)
> - reads all channels in a single batch mailbox call
> - uses a short refresh-on-read cache
> - exposes the sensors via the standard hwmon sysfs interface
>
> Acked-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
