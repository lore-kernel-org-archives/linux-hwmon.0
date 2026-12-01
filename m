Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128875;
	b=y/nzvMjhmM8a7OWcakLd/6JM4Wjsuqi8aB0IwyHK3WYo+rjtAN7u62LmCSxo+v4vt2G6
	 KvrKAl6XLaT6QbpfwRGFbvTGQYJUcDxbKF/CcIlich2bkzgoZ0IsSJ8EZxAM9uQYAjBJH
	 nTx3ceoznHLJVU+uHYJRVHONEdHErO2Vv1Y6UBmzPz9dfdSGM56ttHCHmwvCmFqalOinq
	 CIMNbefViDyKZ3DYkKGnYZLWvZjan409zfqGuN6kRlKnH0rxiaTCTvGW0XVAnNg2PHFuz
	 Nob9UDzAN5zxGhveSXR16L5xCi0on90u8QJLLFHSdoWAywrCJ4clv/8ZBWojNoY/d4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128875;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=zcVq15XCidgCy3rfbDSmkX2k3ihOz06JPI2ctQPJYMQ=;
	b=Npwn1SbBlWJMnw8OlNpcx9x+wkGmlwP+Orfn844s7kF8E5LrA7uWk7gWcy/7bwg8D4P1
	 mgO9i/xs5JXhEkt5Ci4VKokuU3MdLbYYIwBC/Sh6sivIEJEjL5VXvAtjVUdnVbQ/oGpDr
	 EJf7o+w817yE006T7oXqDsHrLegbxXXu5tOMR5PI8XDUOTGCypa3RSXCPcfDWOJXBwL9C
	 RRiIOTpQfPPX+GHv5kZEzs3JUVxLsOSnqp3PFhl/pwwB588vrDEQRJkBY6CjQ6g+Z6bC1
	 hEr/Kc050SLG4cDV547YpVFwoKBb7HqLEjb4l8HotCT1jzST22rQWYsq1858PqI8RZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=NqfzydK2;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0479606A31A
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 12:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0479606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=NqfzydK2
DKIM2-Signature:  i=1; m=1; t=1796128872;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:uN17tlxB+hlZ74TTqh39Suh0z4At
   6E4ZE5FDHWZsocmvC7VSG3fRxK/hgiiTCU/ncg8DIAkBpeV9fuiISnqXo/28DwYPK1kOIUaW9Z7
   dzMP1LvrhtagXDQDaLKIE94zqbkUqjRdZH0vzymFuMduNzcrYgOdpKBvyPzsfweSoC7uEaak9ls
   uxnZmLwL6xoSPtvsJPzH76h52xxMCeOBGOXYss+78f0meBLVz0nEle0wbgMEwpbqGzyO7s73Lcs
   d1X3GA2x3nnJi/xJkfcjeuM31vr6FT021lWf0WU047i2lvX01wy+6MeF0EZ2IHzvX+SeVXvPtWk
   bT+DC0u33klpjQ==;
Message-Instance:  m=1;
 h=sha256:
   XDfxGYVKFoiyszELwkb4+8wdpuotTvULPC0gwEu0HKA=:
   3p129jZ4o5ONt/cSHTjKIptNOTa1YYJALY7pfvlPvSw=,
  sha512:
   5ARtMOSmgjg/IA6xkOk4t2QFWefITyMT6+mFTz9OtphiRyaNela6bE6eFG+zZ6G2Qa53IPJ4ZyI8ulrjlrXRsg==:
   WTH8hwGYZJrkFlIdxpouAmJ5h7z9Ak++AjsK3F5PSluSZzOeJdZweqO0BkwYvO8O9P0r+VtLzmHIDdRaAC5DHQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796128855; x=1796733655; i=wahrenst@gmx.net;
	bh=zcVq15XCidgCy3rfbDSmkX2k3ihOz06JPI2ctQPJYMQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=NqfzydK2LIvpYgPWSWF2JtwDgdkehksOiqB1npXRiWBmL0mmILGW9Vd79o4XT+bW
	 UPT/k6+Y8m+chi2+HYtNd5Audn+khXSOOazqdxkvfMda+cInhsgJp7o2mfwVFvUMm
	 MB9qb6ShhUU3RXQ+h5zAPoSgQ9jRAMMVGsDKlJn6oZA3z+bsSTkCOAPWljrCnIYg/
	 rk81LeZ7pIGdcr9uJ3gGP++TAfbYhbbUmKeGr22F15uoxOiaUrEd7eRtDusikXpJd
	 By2L6GXOFxZ/oBtSRRj4zUTai3T2ZwEiT864MLagjFZeYyG1PyiFL5x/OPK6HPmT2
	 g+LoIQztDKXLZypd7Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MY6Cl-1y08tO1keT-00KaKs; Tue, 01
 Dec 2026 13:40:55 +0100
Message-ID: <9927d1e3-f6ba-4d83-a277-87272ce652c4@gmx.net>
Date: Tue, 1 Dec 2026 13:40:53 +0100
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
Subject: Re: [PATCH v5 2/3] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
To: Sander Speetjens <sander.speetjens@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
References: <20261126-hwmon-da9091-v5-0-0c3570ba9133@gmail.com>
 <20261126-hwmon-da9091-v5-2-0c3570ba9133@gmail.com>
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
In-Reply-To: <20261126-hwmon-da9091-v5-2-0c3570ba9133@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:UZroprl0JR0evE9PwwbROZMf8Es/hTqWfhsf0hKV2uie3jtyWW2
 /D825cfXOtZtAaUzUsWXMGCkRqmTHLc+PnsfNEVwJ4Zn4ODddnYACqLTpQ72G/XRrRVTR9U
 UR2TsUhn0mCucDFxt9qY7yPXAB1K1X3ZPdmMXqWEXF3fjkjrIYh+aLjOkm4s9Xd7hNWVuG0
 boJ9smqCSF6rXicYUM+CA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:x0anDhabwwY=;e1PeV/JSogWHWSLagKZeavAu1er
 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
 lp3znZVoj5L0=

Hi Sander,

Am 26.11.26 um 14:03 schrieb Sander Speetjens:
> Register the raspberrypi-pmic-hwmon platform device
> on BCM2712-based Raspberry Pi 5 systems,
> including the BCM2712 D0 revision.
>
> Store the registered device in the firmware state
> and unregister it during driver removal
> to ensure proper resource cleanup.
>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---
>   drivers/firmware/raspberrypi.c | 21 +++++++++++++++++++++
>   1 file changed, 21 insertions(+)
>
> diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberry=
pi.c
> index 68512224e3ce..a694ecc18f9c 100644
> --- a/drivers/firmware/raspberrypi.c
> +++ b/drivers/firmware/raspberrypi.c
> @@ -34,6 +34,7 @@ struct rpi_firmware {
>  =20
>   	struct platform_device *hwmon_dev;
>   	struct platform_device *clk_dev;
> +	struct platform_device *pmic_dev;
>   	struct platform_device *rtc_dev;
>   };
>  =20
> @@ -249,6 +250,23 @@ static void rpi_register_clk_driver(struct device *=
dev, struct rpi_firmware *fw)
>   	fw->clk_dev =3D pdev;
>   }
>  =20
> +static void rpi_register_pmic_driver(struct device *dev, struct rpi_fir=
mware *fw)
> +{
> +	struct platform_device *pdev;
> +
> +	/* Only present on Pi 5 (bcm2712) */
> +	if (!(of_machine_is_compatible("brcm,bcm2712") ||
> +	      of_machine_is_compatible("brcm,bcm2712-d0")))
> +		return;
since the PMIC hwmon driver rely on the recently added=20
RPI_FIRMWARE_GET_PMIC_ADC, I suggest to check the function of the=20
firmware tag before registering the driver just like the other hwmon=20
driver does. I don't know the behavior on non-Pi 5 platforms, but maybe=20
this also could replace these of_machine_is_compatible() checks?

Best regards
