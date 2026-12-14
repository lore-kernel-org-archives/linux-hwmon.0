Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276428;
	b=OnGXadlfGAzakboNhBZiS+4/dK1rMO3F7veZjiBuOOSF8QldfnnBzJ0zfD60Smn4Egz2
	 7N18xx0Ziv8Y65W5Rrfh0qhGI+z7rnASvQG3rJnvliAvRYCjzvwdOYTdWjlE1AkLQ1pik
	 7zRz6v6g3h13f4baFBzkuOojyBcdPkFkIwFxCgKKiiZhckMcOGh36rn2RcvkPi3fQa0Oo
	 Ne/50Vo180z8WorygMY1WsR7toKvkSjF3a1BqUpjDf6thNYAd077KJoCvijVtTaUmVGM1
	 GOb4FULRG22+LjvDJaV9kOjHkLpZO1WLSI8cOiJ5PTxKM3tb915LISX/nr1kAFTFYhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276428;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=DnAhocW++Zrls4Q2mU800/cZYOfgLkZryIUfASWG3ow=;
	b=tnNFoTMNqLXLJZ8fWm+FKxgewhE1PHW12DwSdskkFw4z/LtTFXffNRHH9ov++SyVTmjq
	 Bwqlw7wmcdA2MtIMFIc03rMw8bgsOV1oeGr24IdL8zZahW05IJx8tr2T8iwih6ttVF+2Y
	 R3CTA3D32ICW7VcdDmpctS/6CyP84JIhiADwK460ehgGk5XlJB7SjmPdnnG/PZ6Vk6NE2
	 /A1CU7dDSdW2+o02VEKkC+T7agtJq+1qLPwj7LysWlCXAb1NXFxml9lRci1Pla2ebenCL
	 z3uW9CBdl65p+XY0qCn8OuOLAfmGE+25hWAg9/sHsqlD8nZfBH83VJNjIqrlQXwcojw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=SbyKkefI;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D132F606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 19:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D132F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=SbyKkefI
DKIM2-Signature:  i=1; m=1; t=1797276425;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:OV9cZd5DVHeo2j4ZJkpUpi6fd5aN
   2nnWuDH6PRUA5ZHPErcSj8EmPXxrUMrhgca2vtAUYVHxF+GWVBoFGLUdDj15tuwBG0gtE8ppN16
   uiFQEHZxaXojsV4TXQ+jJVxCwzv4GXWD7Y2pBfh9mqxtwFylRT/DYAfdEiFSGPcf1+GTdEe0Kd6
   qhy5lC06cHLGnkW5e4CO+V6B5z8e38E7mLSenR5AjiQgQb/1KgciFCl7+AZqt0OWSXYKscu48tJ
   QoLCT/1z+vMDzaUjw5902Rby9M0n/66ME6D4ofS/vWHDtlwL2B0feBF5/HrbTC+2wDAA5t7zCtC
   U3JFWk4n1aK17Q==;
Message-Instance:  m=1;
 h=sha256:
   uX1H/ufcX0cuNcCLJsHgutrpSolYXGKBYfSSfLd3Jvg=:
   DnAhocW++Zrls4Q2mU800/cZYOfgLkZryIUfASWG3ow=,
  sha512:
   MR8AF5Eb1DASIXFGnAmNyYFwD3O6wKAGN3EFJTpI5VwG5Q+HVFwXTkn/slhWBh8chF2fTB491JHqZHxKJXKKOQ==:
   68B6Fyy8/e4JlYQQ0xRE72XcJ5E+VmmiN4x9xKHZqX7qUrxe6SlooepwBXj2XJ8f3touvD987OgNgiJctCOdxg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797276384; x=1797881184; i=wahrenst@gmx.net;
	bh=DnAhocW++Zrls4Q2mU800/cZYOfgLkZryIUfASWG3ow=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=SbyKkefIa+zrfK1zcymzFbfRf8EnwX2UsFBlJ8cDIPwIr3wATiGAJ1ymkLe36E74
	 Nlv7hy+2uNagAmRr+Kr72t/pZe/idIK5NS8N/1ZyRXYOx3gh3cqSZ/v77rEkmhv+I
	 1E5G25/0R/Z/xmVvttoa8DsEpdhlvaocgEeTZCMfq/lBzBe9Ro02tR5R0H2MRoYIj
	 kMWwnIEsR4p75FG2vzHWS8qNEI9niX8gncd9I/VHfmvx9Z6h9+7JThR2bY/b+5iHe
	 2dt/6kVHTdPWCb5nwsJvhHWzM69+Cb1rdZNZmvxPl79tbMUXcZ+h147cbAmP+u7dj
	 ynAtroeu7Z9om41Bpg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M3DJv-1xgmBe3p5Z-003bXm; Mon, 14
 Dec 2026 20:26:24 +0100
Message-ID: <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
Date: Mon, 14 Dec 2026 20:26:17 +0100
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
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
To: Guenter Roeck <linux@roeck-us.net>,
 Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Stanimir Varbanov <svarbanov@suse.de>,
 Andrea della Porta <andrea.porta@suse.com>,
 Phil Elwell <phil@raspberrypi.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
 Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com,
 Jonathan Bell <jonathan@raspberrypi.com>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
 <20261214155220.1137@ccyhp.duckdns.org>
 <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
 <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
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
In-Reply-To: <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:/X4m4Qtm6kFZKmlNuN2ME6VS+pJyzDkAou4VvfU0N1RZuTR2Jyx
 enjGyBKxMn+/FXRHa6rGFH0ymQOcIE3FU7k6LUByHW7oqD0lNjqyuu2VFXcb2uKQ3KOqvt6
 nU3i7mBFuBcumkLZ+JggwGNwZfGRk9J7oDJnon74MJGfO/kPe11fjKEYmP7e/UP2mj6Q1KN
 pNiazjdwmEY0979GHsqig==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:wesn+kAph7A=;ank5HT3/7WhHXy9vp55J3fbnZzl
 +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
 rCrNYAwxn5dR5zF

Hi,

Am 14.12.26 um 19:23 schrieb Guenter Roeck:
> On 12/14/26 10:13, Stefan Wahren wrote:
>> Hi Cheng-Yang,
>>
>> Am 14.12.26 um 09:28 schrieb Cheng-Yang Chou:
>>> Hi Stefan,
>>>
>>> On Sun, Dec 13, 2026 at 09:16:59PM +0100, Stefan Wahren wrote:
>>> [...]
>>>>> +++ b/Documentation/hwmon/rp1-adc.rst
>>>>> @@ -0,0 +1,35 @@
>>>>> +.. SPDX-License-Identifier: GPL-2.0
>>>>> +
>>>>> +Kernel driver rp1-adc
>>>>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>>> +
>>>>> +Supported chips:
>>>>> +
>>>>> +=C2=A0 * Raspberry Pi RP1 (on the Raspberry Pi 5)
>>>>> +
>>>>> +=C2=A0=C2=A0=C2=A0 Prefix: 'rp1_adc'
>>>>> +
>>>>> +=C2=A0=C2=A0=C2=A0 Datasheet:=20
>>>>> https://datasheets.raspberrypi.com/rp1/rp1-peripherals.pdf
>>>>> +
>>>>> +Authors:
>>>>> +
>>>>> +=C2=A0 - Phil Elwell <phil@raspberrypi.com>
>>>>> +=C2=A0 - Stanimir Varbanov <svarbanov@suse.de>
>>>>> +
>>>>> +Description
>>>>> +-----------
>>>>> +
>>>>> +The RP1 I/O controller contains a successive-approximation ADC=20
>>>>> with 12-bit
>>>>> +resolution (ENOB 9.5 bits) at 500 kSPS. It has four external=20
>>>>> inputs and an
>>>>> +internal temperature sensor. Each reading starts a single=20
>>>>> conversion, scaled
>>>>> +by the voltage of the vref supply.
>>>>> +
>>>>> +Sysfs entries
>>>>> +-------------
>>>>> +
>>>>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=20
>>>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
>>>>> +in[0-3]_input=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Voltage of =
ADC input ain0 to ain3 in millivolts
>>>>> +in[0-3]_label=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "ain0" to "=
ain3"
>>>> It would be nice to document somewhere if and to which signal ain0=20
>>>> ... 3 is
>>>> connected on a Raspberry Pi 5.
>>> Well, i couldn't find this in any public document. On my rpi5, ain0 an=
d
>>> ain1 read steady values (about 1.47V and 2.59V), and ain2 and ain3=20
>>> drift
>>> as if they were not connected.
>>>
>>> Phil, or other rpi folks, do you know what ain0 and ain1 are connected
>>> to? If that can be shared, i will add it to doc, thanks.
>> please slow down before sending a new series, I don't think the new=20
>> series has a chance to hit v7.5. We should give them a realistic=20
>> amount of time to answer.
>>
>> Since ain2 and ain3 are not connected, I think this driver should be=20
>> an IIO ADC driver and we should map the really wired channels in the=20
>> board device tree:
>>
>> =C2=A0=C2=A0 =C2=A0 iio-hwmon {
>> =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 compatible =3D "iio-hwmon";
>> =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 io-channels =3D <&rp1_adc 0>, ...
>> =C2=A0=C2=A0 =C2=A0 };
>>
>> AFAIU a hwmon driver should know about the function of its channels.=20
>> This doesn't seem to be the case here. This also refers to this older=
=20
>> discussion [1].
>>
>
> Does it ? Why ? Many hwmon drivers are chip drivers, and the driver
> has no clue what its sensor pins are connected to. The question is
> if a chip is typically used for hardware monitoring, not what
> specifically it is connected to.
>
> There may be reasons for making this an iio driver if it is known
> that the ADC inputs are (or may be) not associated with hardware
> monitoring, but your argument, without context, is just bogus, sorry.
Okay, I'm sorry for the confusion; I misunderstood. From my=20
understanding the chip is used for hardware monitoring and the 4 analog=20
channels are not general purpose.

But shouldn't the driver avoid exposing unconnected ADC channels?

I'm not aware, how to achieve this without io-channels.

Best regards
>
> Guenter

