Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149495;
	b=x2QrfZ3eN0z59WYSA3kYVqcGIfO2cONl1rAX2pPOz88rpHekwHeEfDYwOpQyUFc3WOOg
	 R6Ghv46mwH6MdylPpWUKmMxDHzKQ2VP696wwxyk4AaktoGx/Oj2guBK4JHwC8vLiWd8AJ
	 bLjsc8YmyPsLfUk5+Gi3dUiCDCCQBi7VSWFSsWsU4T3qCTNcU+UDINILiteMV6pkbz9LE
	 A+k6hKyui8+XBlKRL1R4MYQHpcDbpIdzGW0ToByinwgT3SnlQZnhG2dtJSDdde+xabLEl
	 vrvw4pZjTh01oeSvQtOxnwfB0gjcNNMbfbgX8WQS0SZW/Pr4Pb2qcFKLNfhwQh+OzEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149495;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=dNvJwOXPnwqk0LYkkZC85DOcnSRImGiuio7KrZ69beo=;
	b=vj2ZogiTxWN/QqkCkQnvP8X7rFbxs+Id94UD3TiUyceMjWw73EqEeWzZWgte5lXF7VFg
	 hsCh7TGC3pOTxiK6LJmkDdezbftV0Df+xcYEizpJCASlcZndISVb76eWE+2eB9BBo4NAM
	 Igz4SLeB75hpy6emKViAnWPonEoLjD0AJBdH6sTaoA4Hl/5Ae5XtWP0YOQMP/qV30h5X3
	 opWIj3E/It53itPTvb983Fn07jz7TeOGqrJLpKof0EtLVBNxZK6aYh+VyVdf2R9/4uV6e
	 TeTVrWAyusEQG4jkHHRyNNiBVVnWINe/enc3XaZ+82aE9a8BIvEvTui5TZg04B2cUGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Oc6cS74D;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C502606A32A
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 18:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C502606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Oc6cS74D
DKIM2-Signature:  i=1; m=1; t=1796149492;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:kHoOeSLgwCQ0irllPp6INkB6ukYQ
   izcfqE+WdOwoz6OxUztgfIwxJSEq12eb2S9n2yOhYd/OwiIEflxMQ1R8SVlXpQoXnmXEUznw21+
   eENERApFMtImbJDY9QsynjSeV0EMqX/B2HK/MTvTJl3K26rlnP5U+MjKUOQjc+zRNbh54ohl98w
   HvU/GBHUKF1XpujK91BbitZAdxL47DmakDhQnEBkGgtBVY0f72ulICyIRcxKFiSG0JfEJDuq/8Z
   pCcUfGQ5YYYcmhNKAgLq2syF1dY9Z+3OBvkpZwxlTafhB4tYfb//PkszT66iGEugOfb9BD9K60e
   s5jzvipYwo+TAA==;
Message-Instance:  m=1;
 h=sha256:
   tzv5LZzQYcsWRbq5jPBl+1TCsSM3yc4HaZfDbOmYdrU=:
   dNvJwOXPnwqk0LYkkZC85DOcnSRImGiuio7KrZ69beo=,
  sha512:
   HfKAG/diZIn/OFFAV+wbU5Lkkm0N6kNjZjWh8Am1LxeGMaFdRz+UsjwmrZq7F7mQNSj8sz2/dj8SjGiDIiaKSA==:
   z17yI7h1k2ejo6hFWZbsnITBiyH2uCPC/G7fIPKSPUR0zCV9DvlYKGIbD7JiDWisl9mR8YRLtEoQPzkrKiAKGQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796149475; x=1796754275; i=wahrenst@gmx.net;
	bh=dNvJwOXPnwqk0LYkkZC85DOcnSRImGiuio7KrZ69beo=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Oc6cS74DWbM9C15SjvsC82U/sjTFgpwNHc9Em5T/crHvOJ4fBrIV+M03PiE60xXZ
	 6vahTX/7aztg4pM2h5dO58kgM5aO88TdG4n9egYvZvsZhHHD3cgN5m0sD18RhvnVi
	 tKVR0re3mKZU88b+i741G/sp74JFTkY3mGI6GbF8BFshWIB+Dc/1SXXoNVCOwOvAq
	 H3LBn7VePy38khQJJpVAz/CZTU6WoksVX9djAmwTvP674OtOrpjnu5pQ/8z/i425U
	 MN2rDVOMsZjL4fq7wAmX07oKnLiOiNn9c715fv3A5AqIvfGwgt4t1bnGqgkD/tRVq
	 DEDEqGwNaUipIGs1kA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MAONd-1xeHPc2M7n-001wes; Tue, 01
 Dec 2026 19:24:35 +0100
Message-ID: <8f144baf-8eed-4c8f-a197-3820738f1662@gmx.net>
Date: Tue, 1 Dec 2026 19:24:33 +0100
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
Subject: Re: [PATCH v5 3/3] hwmon: add Raspberry Pi PMIC driver
To: Guenter Roeck <linux@roeck-us.net>,
 Sander Speetjens <sander.speetjens@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <rjui@broadcom.com>,
 Scott Branden <sbranden@broadcom.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
References: <20261126-hwmon-da9091-v5-0-0c3570ba9133@gmail.com>
 <20261126-hwmon-da9091-v5-3-0c3570ba9133@gmail.com>
 <5f4e1e81-27cd-4b43-b7b7-d6de1bba9bda@gmx.net>
 <a3fb77f9-e4f2-4703-b886-20a7cc01fe08@roeck-us.net>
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
In-Reply-To: <a3fb77f9-e4f2-4703-b886-20a7cc01fe08@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:echpNa3J/vHFWTwUTmwj9tgxaZwCPzENVCBbvLv6RX9lnVQw9Wu
 tjxDMWS/rQMLx3iFSDG9cbcMV2Y92NZhA3vIiswBeXhKP3nlTzOm0l7hJG4mOcW/eO56IfH
 nTNh2545mAKGVqmPVFXuBGk6T6XY3ONoCuenQdaJPiSvG0gxBeOshItoUzapIrGLtAsgIkf
 ihBpY6Wa/mP0V9yJG8DRA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:EihknTKKXeg=;ltyImfHuDU9SSaySpfQjvompdX7
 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
 ZuKLJO8cTVpEOLOkVtMTc=

Hi Guenter,

Am 01.12.26 um 18:21 schrieb Guenter Roeck:
> On 12/1/26 05:02, Stefan Wahren wrote:
>> Hi Sander,
>>
>> Am 26.11.26 um 14:03 schrieb Sander Speetjens:
>>> Add a hwmon driver for the PMIC found on the Raspberry Pi 5.
>>> The PMIC exposes voltages, currents and temperatures exclusively
>>> through the VideoCore firmware mailbox interface (property
>>> 0x0003009f).
>>>
...
>>> +static int rpi_pmic_probe(struct platform_device *pdev)
>>> +{
>>> +=C2=A0=C2=A0=C2=A0 struct device *dev =3D &pdev->dev;
>>> +=C2=A0=C2=A0=C2=A0 struct rpi_pmic_data *data;
>>> +=C2=A0=C2=A0=C2=A0 struct rpi_firmware *fw;
>>> +=C2=A0=C2=A0=C2=A0 struct device *hwmon_dev;
>>> +=C2=A0=C2=A0=C2=A0 int ret;
>>> +
>>> +=C2=A0=C2=A0=C2=A0 fw =3D devm_rpi_firmware_get(dev, dev->parent->of_=
node);
>>> +=C2=A0=C2=A0=C2=A0 if (!fw)
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return -EPROBE_DEFER;
>>> +
>>> +=C2=A0=C2=A0=C2=A0 data =3D devm_kzalloc(dev, sizeof(*data), GFP_KERN=
EL);
>>> +=C2=A0=C2=A0=C2=A0 if (!data)
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return -ENOMEM;
>>> +
>>> +=C2=A0=C2=A0=C2=A0 data->fw =3D fw;
>>> +
>>> +=C2=A0=C2=A0=C2=A0 ret =3D rpi_pmic_update(data);
>>> +=C2=A0=C2=A0=C2=A0 if (ret)
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return -ENODEV;
>> I think it would be helpful to log this case.
>
> Only if you can guarantee that the probe function is never called
> on systems not supporting the functionality. Logging noise due to
> unsupported devices/systems/chips is not acceptable.
Yes, the PMIC hwmon driver is only registered in case it's only a=20
Raspberry Pi 5 and the specific firmware property is supported (see=20
patch 2).
>
> The function returns an error if the rpi_firmware_property() call
> fails, which does suggest that the driver may probe even if the
> functionality is not supported. That in turn suggests that an error
> message here would not be acceptable.
Unfortunately there is another error case possible, which I was=20
concerned. In case rpi_firmware_property succeed, but the returned data=20
doesn't match (e.g. newer firmware version or something else).

So dev_warn_once(dev, "PMIC ADC length mismatch: got %u, expected %u\n"=20
within rpi_pmic_update() is enough / okay?

Best regards
>
> Guenter
>
>>> +
>>> +=C2=A0=C2=A0=C2=A0 hwmon_dev =3D
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 devm_hwmon_device_register=
_with_info(dev,
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 "rpi_pmic", data, &rpi_pmic_chip_info,=20
>>> NULL);
>>> +
>>> +=C2=A0=C2=A0=C2=A0 return PTR_ERR_OR_ZERO(hwmon_dev);
>>> +}
>>> +
>>> +static const struct platform_device_id rpi_pmic_id[] =3D {
>>> +=C2=A0=C2=A0=C2=A0 { "raspberrypi-pmic-hwmon", },
>>> +=C2=A0=C2=A0=C2=A0 { }
>>> +};
>>> +MODULE_DEVICE_TABLE(platform, rpi_pmic_id);
>>> +
>>> +static struct platform_driver rpi_pmic_driver =3D {
>>> +=C2=A0=C2=A0=C2=A0 .probe =3D rpi_pmic_probe,
>>> +=C2=A0=C2=A0=C2=A0 .driver =3D {
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .name =3D "raspberrypi-pmi=
c-hwmon",
>>> +=C2=A0=C2=A0=C2=A0 },
>>> +=C2=A0=C2=A0=C2=A0 .id_table =3D rpi_pmic_id,
>>> +};
>>> +module_platform_driver(rpi_pmic_driver);
>>> +
>>> +MODULE_AUTHOR("Sander Speetjens <sander.speetjens@gmail.com>");
>>> +MODULE_DESCRIPTION("Raspberry Pi 5 PMIC hwmon driver");
>>> +MODULE_LICENSE("GPL");
>>>
>>
>

