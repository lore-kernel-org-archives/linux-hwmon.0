Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133741;
	b=OywlkeUwfXdYqdXCLwqwH/rB77YOmPTa6vFHOZSl6dpDk9t10OgcMyYkiiheyQjk6//c
	 xx2t7jgvycRIue2xzURE5MD1nJEl43plTF+7ghRF2YyAI6lpP3oc1IAJz0sa5tsRgvEgy
	 eB5anvaeTC2TAs2TPhPw4V0QaS7gVnp9q3N0m2G6UIgz4GkQTr//BQzTX4vqyhED7x+FR
	 jghXpvTEvWVuvtUhQk/nyq3f7CIYE2NW2r17631H9UhyGtWvOxZdDqLBJ9mbm7kNi8Ic5
	 VSYbCujjr7XPkdQwbxmZ3+jrcrheDdijK7DbX2uKs0Da3dhIu2snTYOWTYxK9klMh7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fBlRhbNg2/se0n5LRbx55w9th/VGLSOVNc8UtXT0bQg=;
	b=TJ8FxOfUvCU/3bCukYQ4Wg5ubYE8RLXhbj3I5baFKY6PN3q5NGdj2Phwmn+448yvEBZP
	 2MdjioQhUaOp5i3U3RhYAzIrBfCGjUgSKlweGfGy/0zf/wjuSyyH3pSQOkav7xpg2NY1Y
	 u+aYQurj7GVyED6aZZwa0dAlBkuW+UUn8TzfNSONYTPwi1vxFiS7iVmQdy54TtLqQPTSG
	 5beohwCgjheMO3k4XF9CKZ9Ukrtuxu7dfovOKrX+qAfTvkQQ1QD3wqr5cv8aUOo2/+SQQ
	 fhSFTmugBvjEQyV2CMNaBP5rKNVnC7cr1teKRO6ilnXcxrhuDXmRv8MuCpGpAYOmkgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kv+DZneS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28436606A32F
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 14:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kv+DZneS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FE081F0089C;
	Tue,  1 Dec 2026 14:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133740;
	bh=fBlRhbNg2/se0n5LRbx55w9th/VGLSOVNc8UtXT0bQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kv+DZneSht9B07DsjjPYIY/Tj8wL6wPOhndIYWhWfWo9gM6EwU+3hmwolSh6C4hqg
	 4tbtY+Q92uqnIGJO7cKJKBKq5xX+ijw4rVTqPAsU9TLM4Z8R52eNLyisWmWaSUSpy+
	 Fmek/hltimKnVdnGqEmFK/BKH2G3wrqYrjWJmkYKYIbwldhAKyKMfuDx8YMHyDBWUJ
	 exoNOCIBbjuFewZhRrcMq3MGJ+BhwnIe+c6k8HBZBQC0zRnQtFFTJn+19dUfWJdNQQ
	 8iZfscBbUsMpyMycdIpvlS1mver+F006CB91QWoxXymC7VpvH1etVZUZUbxHMC5sFG
	 LL6xetjHH0DTA==
Message-ID: <sashiko-outbox-243444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] firmware: raspberrypi: Register PMIC hwmon
 driver on Pi 5
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sander Speetjens" <sander.speetjens@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261201-hwmon-da9091-v6-2-3e08054ea066@gmail.com>
References: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
 <20261201-hwmon-da9091-v6-2-3e08054ea066@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 14:02:19 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] firmware: raspberrypi: uninitialized packet in
  rpi_register_pmic_driver()
--

commit 5caf82471f51c9b3669743e9107b253030403d88
Author: Sander Speetjens <sander.speetjens@gmail.com>

firmware: raspberrypi: Register PMIC hwmon driver on Pi 5

This commit registers the raspberrypi-pmic-hwmon child platform device on
BCM2712-based Raspberry Pi 5 systems and unregisters it on driver removal.

> diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberryp=
i.c
> index d4f4753d39656..686bcc4af818d 100644
> --- a/drivers/firmware/raspberrypi.c
> +++ b/drivers/firmware/raspberrypi.c
[ ... ]
> @@ -249,6 +250,30 @@ static void rpi_register_clk_driver(struct device *d=
ev, struct rpi_firmware *fw)
>  	fw->clk_dev =3D pdev;
>  }
> =20
> +static void rpi_register_pmic_driver(struct device *dev, struct rpi_firm=
ware *fw)
> +{
> +	struct platform_device *pdev;
> +	u32 packet;
> +	int ret;
> +
> +	/* Only present on Pi 5 (bcm2712) */
> +	if (!(of_machine_is_compatible("brcm,bcm2712") ||
> +	      of_machine_is_compatible("brcm,bcm2712-d0")))
> +		return;
> +
> +	ret =3D rpi_firmware_property(fw, RPI_FIRMWARE_GET_PMIC_ADC,
> +				    &packet, sizeof(packet));

[Severity: Medium]
Does rpi_register_pmic_driver() pass uninitialized stack memory in packet
to rpi_firmware_property()?

rpi_firmware_property() copies sizeof(packet) bytes from tag_data into the
DMA-coherent mailbox request buffer before sending the property call to
the VideoCore firmware.  Passing an uninitialized u32 sends 4 bytes of
kernel stack garbage as the RPI_FIRMWARE_GET_PMIC_ADC request payload,
which can also cause the firmware query to fail and skip registering
raspberrypi-pmic-hwmon.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-hwmon-da90=
91-v6-0-3e08054ea066@gmail.com?part=3D2
