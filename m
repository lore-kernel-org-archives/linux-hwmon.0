Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215606;
	b=bmB+GXau/rLwyZOFAWu8+e0hinMgoJukLEoMzf+FDqoyR+stAGOUOoRCqS5uRdcw61rk
	 BPdaRG2S+Gy0C01/29IH7t+6mgReV0BStZWNgPLOsLKJM2GKugYK7XkkYdbIahirplfSq
	 owkXxQdk/VjgijxiqmTD6/ME1ZlqH64v0F1VR3OuXQ3IzHKMuy7aQP0OfnAHsjGc+ysSV
	 WZJUaUW6REDY0+KLcZp2RiyYEk09t1F5nk5o6s3q21qrsArSrk4zaBJOghv0KhW/2Fskp
	 Yha7eQYbpIKPZAv5Uy0aiKeXaebeJ8IilK8B5jQF+ojEe1Yu/7oPvvAZVGQ0vkNbbYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=065EZMwkMdjYKehs+rXrQdar3jOf6dofHGXPldr9vpc=;
	b=vCW0aSeqNfQHA/1CEpl+btYhvAEGbcuNWJKRJKLkwrGTE1foBvqiTVFbdWhV/JLY/wbR
	 XSlWuNnp1Zi2JlGQFajzLUX3Af+6Q6AeLroCH9xGnm+HewEWkSxJQ3gdJoGGwuRK6BOJy
	 Av0HBN6u/UXV8QDqI4R6QvkP8J7YIoX7t7uE/edflG1dFQYM0Fpg4lVnnMOUe2YFW2eKM
	 Q2T5YH+8cCcHr8NCcReaSgKlVpJg9Hs4wObl+Bb9nX5YLaR3mU5x/dXUG4vqZoKwtvf7j
	 Cg092Pqe3QJ/BXYHqSKkrX+WQSD/UoamPu6laCJkPK3LBwq/g5MaVWkTEOe8wNBt/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2akYAQK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3E0606A329
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 02:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2akYAQK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F10EF1F01564;
	Mon, 14 Dec 2026 02:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215606;
	bh=065EZMwkMdjYKehs+rXrQdar3jOf6dofHGXPldr9vpc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=F2akYAQKmdQjQ233efReqfdm/s409LGk4En9HV3/uug4KmLheSUUjRBBdEK4yeXw1
	 7UjPan2nGdEz4IfRNCUlJ6UmrksUtNOxXbdyB4rHFth9M+aIloDLIQYodAuPiTWiiw
	 VXavMBM9Lfap8w7xsGAd1+vjCAOrH11FIKiYFwX0SAcQ4dFJ6DpFKDODN+4IRAh64t
	 dcUp7mdBhFe4mCUkWksIGHgxgRWBjCx47mTbfa7imhrtveE+hMpiCMjONiiB4alEAk
	 BLv3UTFMTT7exHb1a2Ih+N7x3ZdV7tXj0IDejq9vje8EEkhX+7N/Fa4HVdyaKp2sKl
	 BTK+EExTlSOnQ==
Message-ID: <sashiko-outbox-267662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] platform/x86: bitland-ec: Add driver for Lenovo
 ThinkBook 16p Gen 2
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?THVpcyBGZWxpcGUgRG9tw61uZ3VleiBWZWdh?= <ldominguezvega@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <d179f86795101b18ae743e9528228548b023ac41.1797215076.git.ldominguezvega@gmail.com>
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
 <cover.1797215076.git.ldominguezvega@gmail.com>
 <d179f86795101b18ae743e9528228548b023ac41.1797215076.git.ldominguezvega@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 02:33:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] platform/x86: bitland-ec: duplicated module-name paragraph in
  Kconfig help
--

commit 0a60979a379bb7499301b28ba95b9a062d923898
Author: Luis Felipe Dom=C3=ADnguez Vega <ldominguezvega@gmail.com>

platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2

This commit adds the bitland-ec platform driver for the Lenovo ThinkBook
16p Gen 2, exposing battery charge thresholds via the ACPI battery hook
and creating an auxiliary device for fan monitoring.

> diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
> index 9ce384e0475ea..c53d4c9ca6c5b 100644
> --- a/drivers/platform/x86/Kconfig
> +++ b/drivers/platform/x86/Kconfig
> @@ -120,6 +120,24 @@ config BITLAND_MIFS_WMI
>  	  To compile this driver as a module, choose M here: the module will
>            be called bitland-mifs-wmi.
> =20
> +config BITLAND_EC
> +	tristate "Bitland EC driver for Lenovo ThinkBook 16p Gen 2"
> +	depends on DMI
> +	depends on ACPI_EC
> +	depends on ACPI_BATTERY
> +	select AUXILIARY_BUS
> +	help
> +	  This driver supports the Bitland embedded controller of the
> +	  Lenovo ThinkBook 16p Gen 2 (AMD). It sets the battery charge
> +	  thresholds via the power supply class. Fan monitoring and
> +	  control are provided by SENSORS_BITLAND_EC.
> +
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called bitland-ec.
> +
> +	  To compile this driver as a module, choose M here: the module will
> +	  be called bitland-ec.

[Severity: Low]
The module-naming paragraph in the BITLAND_EC help text is duplicated
back-to-back.  One of the two paragraphs should be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797215076.gi=
t.ldominguezvega@gmail.com?part=3D1
