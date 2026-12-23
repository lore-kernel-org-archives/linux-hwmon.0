Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038566;
	b=J9T2MN4UIHLM3A56AW7HBkhRfyItG7PMuHuGbOGynPma2omZJRjE60cCDtK7ylALNhnS
	 DxIizGM7ppLCvMik5Np9TbkriTAcCa8oNQi4x243iOF1kcwqbSYuKHNkaFp8TZwiKzh9f
	 Vf0ftwnGeQtXGZzTiaYKUBVgQ08K5Fv5BH9DjJwKa8Vf99nZ2BLzCt+21WNh64+o+L0b0
	 L5WSZjCyogMw/5KUYxw5ck4Hx1yCLf16jsig04rSSYYMjsAstCvKDGyH/gKEYBVj7Dik2
	 TMaTUSgEis3Ejd+JFs3Z77W1wICTZRxziUFLBiGpQp0GEjm/WtWUZbeppg1gN+S8JAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038566;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=cKbsMiKxUqBEaU8YkL6ca8s3JU0fz0oZDbWSG0xjHW0=;
	b=zGd5lMs/Br44+ryVt2Ykp/iHUnp2SmRh+3ETvNcB+W/xr188UPIq70GfHvRTihF2K3nx
	 DRvCe7wMKWN3Cra3JTpuHvkQbeQW4o0I4znJ6P1hbVP7t8ueiWVB7McciSp6gGEHa/5ZK
	 VHzcBud3qwfxP0xTG93jHFbncCiAtydLC5IyNlmTTlNG5aaugvFTayz3VMyP6pQp+jQks
	 o4fpAMGEoO6cEvgPM2+9KoxQ+yNVeV07b//JtzWE1yGWp7Bdy/doZQkCJAU2TCAlyZwBr
	 DSupg+4/UKAk4Y2fNnqET8wq0eMp6j+xiL6GnF+Yzi4HcSrlI9mjheM3pBAJkmt6QkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=FimVFKaM;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FB3606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 15:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=FimVFKaM
DKIM2-Signature:  i=1; m=1; t=1798038563;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:TgOvVPwJllLKCzz2H3TQU9Hah0HS
   cTbaWatbtEYHAQb7lEo7CJuQQxuy45xO0nbe2Dws9+LhfRlC8/EazKqoboVfQJGXjZVXLwVeKit
   ZG9LWkHJF+sgY7Ix/l8aalO4gl3k2aw9NEHKt/qhv7nHGRL9Iw7Qh2OnguotAARoVgHbyaH5e8I
   5CY37tKSUqQKnvOtDZA4GA9sjkYcg9bBzfjHWvdRnqtOe78DGcqK/SWGTVpk3PsQkk3RmCW9vcR
   knIE9VvBMexA3LKQxuwogwQUGepwBzQdMuPdU9gxT8N6zqRaiPZlGGxtpPOXZAwx1AIt/iUV1Lr
   by4gPIaoD4e4wQ==;
Message-Instance:  m=1;
 h=sha256:
   t47Ysw2FwxWuVwxOHxauH40t9Tdcp46Nccrh02jQAoY=:
   mqNp/pQDWmY0MA7hXqG1rqoFL+euBD36W2hKwC+b6H8=,
  sha512:
   BtH7AINAZKlONs7NmAA5t4iKCmiurzxTkcVa7BcQ4t456LTO7GI99gWUk5zuxEvzdPk/9ZRIOvqvOUzxbKiY4g==:
   83kjQQ9vobmELHWCJuczDFkJIBpVfMqMb2QGn5edevXeXTMJGCcoNF4+IYzuDbBcTp+W8FJVttXdnLy9o/WRqg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798038545; x=1798643345; i=wahrenst@gmx.net;
	bh=cKbsMiKxUqBEaU8YkL6ca8s3JU0fz0oZDbWSG0xjHW0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=FimVFKaMUBMhRRTlcy31UVdvEINGh162XwwAebCk4gHptS3rFnFBKDSJ9aGKVx3L
	 7oSWb9vvI2UDZolxMIONEtImbuGO3gvRiV5v5c9QhqzoJFoxx6i0xr94e/+OX+imG
	 XpOeVG6VACgpYRJvPYykM+8RYG34uYHYxfW+Xolafr5r4vpaSz0w5LwutbpcPYqV5
	 VBanTnuAgVKTlhDv0ueQG3ClqJOpNB4z/aIwcfRMVXMHjsIl6ZjprhVooIw83YPJi
	 byEptSg0nI+IQPqWsNxe62rRapJI8MaG6rau6D2pm7MM7Fzh4POR5ME8tSJA4oDO1
	 S+S8X686DOiwS81mhw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MiJVG-1yKPXb0Acw-00mr3Y; Wed, 23
 Dec 2026 16:09:05 +0100
Message-ID: <36ac6bcb-bec7-4c37-8f9e-7b0345ae40d4@gmx.net>
Date: Wed, 23 Dec 2026 16:09:01 +0100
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
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
 Guenter Roeck <linux@roeck-us.net>, Phil Elwell <phil@raspberrypi.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Stanimir Varbanov <svarbanov@suse.de>,
 Andrea della Porta <andrea.porta@suse.com>,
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
 <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
 <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
 <20261217001506.fa77@ccyhp.duckdns.org>
 <20261223222405.d56e@ccyhp.duckdns.org>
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
In-Reply-To: <20261223222405.d56e@ccyhp.duckdns.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:P7jXCGMGx6VIXtWH67z5j7/n/hCkwX7WE2fHZ2fpDGkDuws2FcH
 nFCi02z8AFFpwWbgGRoprSQX6he7eK1fS0GsXl88ImEzTPypb3jPe01qRVAX8vPqfGqsjnP
 TWJs19N6mBhn/IZZaXjMyD7Dc4+6DuiCsSfxLyBcO3VkK53U2sLm1C1N3p5vfOFl7AMd3mL
 bAttQMLGmXSpYYSVoJx9g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:c+p6dt5XnCk=;QGNpiAKE41+NoiGbRz3XJU49a7L
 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

Hi Cheng-Yang,

Am 23.12.26 um 15:30 schrieb Cheng-Yang Chou:
> Hi Phil, Guenter, Stefan,
>
> On Thu, Dec 17, 2026 at 12:26:50AM +0800, Cheng-Yang Chou wrote:
>>>>>>>>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
>>>>>>>>> +in[0-3]_input=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Voltage=
 of ADC input ain0 to ain3 in millivolts
>>>>>>>>> +in[0-3]_label=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "ain0" =
to "ain3"
>>>>>>>> It would be nice to document somewhere if and to which signal ain=
0 ... 3 is
>>>>>>>> connected on a Raspberry Pi 5.
>>>>>>> Well, i couldn't find this in any public document. On my rpi5, ain=
0 and
>>>>>>> ain1 read steady values (about 1.47V and 2.59V), and ain2 and ain3=
 drift
>>>>>>> as if they were not connected.
>>>>>>>
>>>>>>> Phil, or other rpi folks, do you know what ain0 and ain1 are conne=
cted
>>>>>>> to? If that can be shared, i will add it to doc, thanks.
>>>>>> please slow down before sending a new series, I don't think the new=
 series has a chance to hit v7.5. We should give them a realistic amount o=
f time to answer.
>> Sorry for sending v3 so soon. No rush for v7.5, I just had time to work
>> on it. I'll wait for Phil's answer on ain0-ain3 before sending v4.
>>
>>>>>> Since ain2 and ain3 are not connected, I think this driver should b=
e an IIO ADC driver and we should map the really wired channels in the boa=
rd device tree:
>>>>>>
>>>>>>  =C2=A0=C2=A0 =C2=A0 iio-hwmon {
>>>>>>  =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 compatible =3D "iio-hwmon";
>>>>>>  =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 io-channels =3D <&rp1_adc 0>, ..=
.
>>>>>>  =C2=A0=C2=A0 =C2=A0 };
>>>>>>
>>>>>> AFAIU a hwmon driver should know about the function of its channels=
. This doesn't seem to be the case here. This also refers to this older di=
scussion [1].
>>>>>>
>>>>> Does it ? Why ? Many hwmon drivers are chip drivers, and the driver
>>>>> has no clue what its sensor pins are connected to. The question is
>>>>> if a chip is typically used for hardware monitoring, not what
>>>>> specifically it is connected to.
>>>>>
>>>>> There may be reasons for making this an iio driver if it is known
>>>>> that the ADC inputs are (or may be) not associated with hardware
>>>>> monitoring, but your argument, without context, is just bogus, sorry=
.
>>>> Okay, I'm sorry for the confusion; I misunderstood. From my understan=
ding the chip is used for hardware monitoring and the 4 analog channels ar=
e not general purpose.
>>>>
>>>> But shouldn't the driver avoid exposing unconnected ADC channels?
>>>>
>>>> I'm not aware, how to achieve this without io-channels.
>>>>
>>> I hwmon drivers it is usually done with per-channel sub-nodes which
>>> would be disabled or not provided in devicetree if a channel is disabl=
ed
>>> (and could provide a label if the use is known for a given hardware).
>>
>> If some of ain0-ain3 are not connected on the RPi 5, v4 can add channel=
@0
>> to channel@3 sub-nodes with reg and label, like ti,tmp421.yaml, and the
>> rpi-5 dts can disable the unconnected ones. Would that work for both of=
 you?
>>
> I looked into what ain0 - ain3 are on my RPi 5 (8 GB):
>
> - ain0: steady at 1.467 V. That matches a 10K pull-up to 3.3 V and an
>    8K resistor to ground. A reverse engineered CM5 schematic [1] uses 8K
>    to mark 8 GB of RAM, so I think this is the RAM size resistor.
> - ain1: steady at 2.59 V. Probably another configuration resistor, but
>    not sure.
> - ain2, ain3: drift between about 1.4 V and 0.9 V, depending on how
>    often they are read. The CM5 schematic only has two ADC inputs wired,
>    so I think these two are not connected.
>
> Phil, does this look right to you? No worries if you can't share the
> details.
>
>  From what I see, only the die temperature is useful for monitoring on
> this board. I would keep the hwmon driver, add the channel sub-nodes,
> and disable all four inputs in the rpi-5 dts.
Thanks for the investigation. I mostly agree with your suggestion, but I=
=20
would enable the first 2 analog pins for RPI 5.
> Guenter, Stefan, does that sound good to you, or would you prefer an
> IIO driver? I'll hold v4 until this is settled.
IMO, please stick with hwmon.

Best regards
>
> [1] https://github.com/schlae/cm5-reveng/blob/7fe61ca84dcf674cf672bb0abd=
472722dad6702e/CM5RevEng.pdf (page 11, top left)
>
> Thanks
>

