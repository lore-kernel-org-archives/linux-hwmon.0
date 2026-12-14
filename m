Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272079;
	b=MTJbOH9D1ME6q6DTEKeOoVnnHw8VrbqXTTLKBCNJLhVx8PVL4kFdGugrmltGIGNmuRdW
	 nls2maFSwBDA7ra59uvQVeu3h/bNmCKuyMnVXgjeBAGNSI1Cup/Ii7c6t9Xi7KEFy55xY
	 e7uUbrcOf9+fZgjJ4bUb53QXirvnWCk1XnUDYux4eqVWc5MQpt8V4qmxUidEC37jG0yHO
	 0xjUgjprwKsjNJSc2s2wrb4VfUQfThl6f2aD0TUzkGk/qgQTIR0fs3Te9k9Qxqy91SAj0
	 HZ6iL68eY6pu5ypmXvgtEwxWkz0ZPnAVkGbUWHNwEW5E9bXfKNgpp2i9A2ZmEQIbP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272079;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=MBTxo/Ns/tP09KrsM5wKsdi24uxZZHuWYO/cKHtc4zc=;
	b=1JOMuceIW/RciQWW6y9jm7l34yEwPnXvCw6vM5dykaJn4y9Du06LY5JoBLZpkTJLbZA7
	 lmN3MjffvfGTJ1AyJ/KVrSsjWlNmSQF6Ox1vnrXTB6UR6nBiYDFXuRsZHwBLqBxeVN+F4
	 GBxhwi5azd23+/N7oHRBaxJOHwsqKflGhM6vx2DUKCanh5FTaj/p3Tkm9JV1YCrpD2QIe
	 teMopuqYW7jhoy0vtY951wwydfZCPlvX9louOzVPF44X/MnVKr4MnMks2ZkcjYnV+HEC7
	 eJ0sVkg3S7tDXJ2b9pYJTvJODC9esMY9R9G22Csn/Nlx+vZ//q1+qpZ1lXzuTnAMK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=dp+VuaYM;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04F8606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 18:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E04F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=dp+VuaYM
DKIM2-Signature:  i=1; m=1; t=1797272076;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:eTfx/2HbNxJHQM+Eil3ElqcTmLIU
   pCYe8ZXsMatO6juFOQW6N43CYiX0D/Njow2+Zp69phrSPXpEFzNhEqA3u5bnOtHUHindu0pt/00
   lj7CGz8BzrRPgZyq8OIW+4GViEc4tonLHcpJDR3wn6vyY0nXOOWic0eYEOYjtN2JJ0R+0G8hp0r
   ksB18KkL3r1HGTR1T4y8GqDnC5CWa8PiHU0o872TqdP/6qKXRYR4ccADrBGRrcK+GF9GbIZg6b7
   e32LXwabdi/lbfNtq+cRT5OFZWkYX9N8t6vHrbRO2eQgmef66H7IiyLlFe7ytJ06JiDHw+Y5oWq
   lZAVzO45rGj95Q==;
Message-Instance:  m=1;
 h=sha256:
   ydxUBDFoc9hsKU/e370SIP3gvhvtGJnrxFWV9FqI8/k=:
   0AXEITC2KP1xixRio2dF3vAZhUzxYj1D/y9OI+aD8Ao=,
  sha512:
   CUyM+HG+sdRA5OR/oNvMU3Sbgvmb72OqOaWSAnOH2lzWyvyKE3RaVxe2S1mreDkm0dspVyFqQiHUomVUZ9cMLw==:
   SLMT7iNA4/X4URTbZDJPF6J9u8n+Jxty6TX2fVYuQYJ2zWcjz6LDkoBaA4jqPbAFjaBI6HzrDpIWU3nZ7yTtSw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797272031; x=1797876831; i=wahrenst@gmx.net;
	bh=MBTxo/Ns/tP09KrsM5wKsdi24uxZZHuWYO/cKHtc4zc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=dp+VuaYMS/5OhLXfu4Zz4gyz1CewmGB7QJZuxRqQF3xssdhausY7ZKEKH9mhPluj
	 /mFjkwWj/tCrUTDeP5y2xY0CfoNVoGo5k7fWDfXEjiFcJtxsrGW8xpfpBOsp/kXsg
	 fTULy9MQCLFSyttC3mxcxT+eLTLyDYZBOrVCEtIucmDmmcgt2JyxLgmocEFtMqfnO
	 X6FGzF/1/q7cNXWH2KSZG8LNn9YecTdjH4wbfwfKwDYsc4COqn0qKBbTZgNAJ9PKt
	 r2GwKjaOZ1j9nChSYURFTcSirnjioTq+1SHF0tl63k1Zyf7hv90bjgM1PXpp7mu5k
	 hOQwK85kEIM9hFuAzg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MV67y-1xnew50LTC-00S3so; Mon, 14
 Dec 2026 19:13:51 +0100
Message-ID: <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
Date: Mon, 14 Dec 2026 19:13:48 +0100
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
 Guenter Roeck <linux@roeck-us.net>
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
In-Reply-To: <20261214155220.1137@ccyhp.duckdns.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:NeEWhVj/hpcO7q4ZBMA//KFz5e+MPEVd8LPzORusclzDvZMGjZG
 Qkbog45tBM9nPUN3gHKZ5newOLthPRLdCet2yHEvkYOhSlylo+DnGI9f/sUEeGDdlIS12bS
 Hi74hNclxnlcQ7C6fGqV/tk12aA4e9zLInhbzzE6g/9FlsLmelyVUxOLu8oqcV4rIAd3H2D
 89ZU2xvji7rGb22PXUgKQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:fOgOc6/70jE=;OazzqHn4TbNmIs8kAMNhyYQoLO6
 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

Hi Cheng-Yang,

Am 14.12.26 um 09:28 schrieb Cheng-Yang Chou:
> Hi Stefan,
>
> On Sun, Dec 13, 2026 at 09:16:59PM +0100, Stefan Wahren wrote:
> [...]
>>> +++ b/Documentation/hwmon/rp1-adc.rst
>>> @@ -0,0 +1,35 @@
>>> +.. SPDX-License-Identifier: GPL-2.0
>>> +
>>> +Kernel driver rp1-adc
>>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>> +
>>> +Supported chips:
>>> +
>>> +  * Raspberry Pi RP1 (on the Raspberry Pi 5)
>>> +
>>> +    Prefix: 'rp1_adc'
>>> +
>>> +    Datasheet: https://datasheets.raspberrypi.com/rp1/rp1-peripherals=
.pdf
>>> +
>>> +Authors:
>>> +
>>> +  - Phil Elwell <phil@raspberrypi.com>
>>> +  - Stanimir Varbanov <svarbanov@suse.de>
>>> +
>>> +Description
>>> +-----------
>>> +
>>> +The RP1 I/O controller contains a successive-approximation ADC with 1=
2-bit
>>> +resolution (ENOB 9.5 bits) at 500 kSPS. It has four external inputs a=
nd an
>>> +internal temperature sensor. Each reading starts a single conversion,=
 scaled
>>> +by the voltage of the vref supply.
>>> +
>>> +Sysfs entries
>>> +-------------
>>> +
>>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
>>> +in[0-3]_input		Voltage of ADC input ain0 to ain3 in millivolts
>>> +in[0-3]_label		"ain0" to "ain3"
>> It would be nice to document somewhere if and to which signal ain0 ... =
3 is
>> connected on a Raspberry Pi 5.
> Well, i couldn't find this in any public document. On my rpi5, ain0 and
> ain1 read steady values (about 1.47V and 2.59V), and ain2 and ain3 drift
> as if they were not connected.
>
> Phil, or other rpi folks, do you know what ain0 and ain1 are connected
> to? If that can be shared, i will add it to doc, thanks.
please slow down before sending a new series, I don't think the new=20
series has a chance to hit v7.5. We should give them a realistic amount=20
of time to answer.

Since ain2 and ain3 are not connected, I think this driver should be an=20
IIO ADC driver and we should map the really wired channels in the board=20
device tree:

 =C2=A0 =C2=A0 iio-hwmon {
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compatible =3D "iio-hwmon";
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 io-channels =3D <&rp1_adc 0>, ...
 =C2=A0 =C2=A0 };

AFAIU a hwmon driver should know about the function of its channels.=20
This doesn't seem to be the case here. This also refers to this older=20
discussion [1].

Best regards

[1] -=20
https://lore.kernel.org/linux-arm-kernel/CAMEGJJ0KqPX462iigbMP+fwoyZgZ1J1P=
qaWt82MrNTW1VMwbpQ@mail.gmail.com/=20

