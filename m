Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236468;
	b=YM8RpDMiACbIi9a3+c7vI3riamUEik3pVx9iKaONaoH1BdRRSNtZSRkS4edFGVtUsvJz
	 Ad1jG95wOCDrIjc+KLU4ztUBWOWgRnlvVO9g0vFBOYK7Ra20ynYf5SKbJp35RxKvY5z9A
	 uGa29HAoxArHFoOIUOJhRtQPgrL/kyjuBcaJeHkLHdh8LSodtB4e59PmvGMVO9Xp61lkC
	 laTgr/h4Ljv/jVXqqg95azPUfSxiNWYDcUgqBJgHhJFkle3Nr+Yh2QAYlnKy0O3wlh52n
	 HXBkV5curs6zECrKU86h2VN9yAqCFfdXpTJeg4ZLqf4QrwzuZkVCmEXScNMcqpameBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZHPktqgcxo7YOaqxOtMgCudQggGTkp2+fKXoVxHP2E4=;
	b=HJL2iOZgk6qdK3/32SKh7YItMSAfTSCZ0XUnKvls2bUNLdFlOojjTyuku00aqIKYC69/
	 CRZVhvamzd67QiYTaDli/KoYau8uGYZI9IkyCF+miGmzLMjZ39YCSbC/Ntlluc4QJ7IKX
	 H5rw2gJqWu0s448P92yAeQ6mZRP0OzCvFS8Ddx3lBP4YoPI2yqHgZaQy4uZ/OcCMDHSPV
	 FfH7s60mvr5FBrSOALFhg2P9C1mElcSH0k9ypfYzl0QD3cQ6LGNR7MkRO6x+MmXHN7xd1
	 uJxwb0PW6fj9FL+qhY+Bfgn3ageEF13KVLo7rTtY17VREjE8hnMkBpMjW5xQkeOxgug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYneIKEJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B973606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 08:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYneIKEJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A351F00936;
	Mon, 14 Dec 2026 08:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236467;
	bh=ZHPktqgcxo7YOaqxOtMgCudQggGTkp2+fKXoVxHP2E4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gYneIKEJWzb4o21BdtVnm2zoisBFGqUQoeED1Oh0LOPLN5cq8aDSoY8xu3iKMLqV2
	 F1nXTAA3YcRWxzm2U1G63yZzgEcwtxkeNLUudl08XEquqdgpmKDjsly4tF2I+aQyky
	 g+IRygHmlWvb7gBJ+dxQFDPJi2C0rtQkyQCtcv3ENGunvpZWygqrthDfAZva+3+agf
	 91frPEOFOr4Fa5Vzr1MCWSpu6HUZl70JYDi0xS8f2DRKjndf0hOPM/JzYKtkNsligU
	 GOMxfbvF+ATghYdBKsspucS52LPAbRR5pU7rFkSRij+68OCzau4AgF/4g19E5+H/LG
	 yhzJcZq4r/I6g==
Message-ID: <sashiko-outbox-268081@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/8] hwmon: surface_temp: Add support for the KIP
 thermal sensors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Schellhas van Kisfeld" <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214-surface-sb3-dptf-v2-2-7d845d21032c@schellhasconsulting.de>
References: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
 <20261214-surface-sb3-dptf-v2-2-7d845d21032c@schellhasconsulting.de>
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
Date: Mon, 14 Dec 2026 08:21:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: surface_temp: missing ssam_device_is_hot_removed()
  checks for KIP
--

commit 5a38dcf82cdda472755f1d8dec7a35c9ab436d1f
Author: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhascon=
sulting.de>

hwmon: surface_temp: Add support for the KIP thermal sensors

This commit adds a match entry for the KIP target to ssam_temp_match[]
so the surface_temp driver can bind to thermal sensor nodes on the
Surface Book 3 base.

Link: https://github.com/linux-surface/kernel/issues/117

> diff --git a/drivers/hwmon/surface_temp.c b/drivers/hwmon/surface_temp.c
> index 8510bfa60b0d0..078c1adb207fc 100644
> --- a/drivers/hwmon/surface_temp.c
> +++ b/drivers/hwmon/surface_temp.c
> @@ -216,6 +216,7 @@ static int ssam_temp_probe(struct ssam_device *sdev)
> =20
>  static const struct ssam_device_id ssam_temp_match[] =3D {
>  	{ SSAM_SDEV(TMP, SAM, 0x00, 0x02) },
> +	{ SSAM_SDEV(TMP, KIP, 0x00, 0x02) },
>  	{ },
>  };
>  MODULE_DEVICE_TABLE(ssam, ssam_temp_match);

[Severity: Medium]
Does binding to the detachable KIP target require
ssam_device_is_hot_removed() checks in ssam_tmp_get_available_sensors(),
ssam_tmp_get_temperature(), and ssam_tmp_get_name()?

Previously surface_temp only matched the non-removable SAM target.  When
the Surface Book 3 base detaches, ssam_hub_update() marks child devices
hot-removed and schedules asynchronous removal via
ssam_hub_update_workfn().

A temp*_input sysfs read in that window submits a synchronous SSH request
to the detached KIP controller.  Unanswered requests wait 3000 ms
(SSH_RTL_REQUEST_TIMEOUT), stalling hwmon_device_unregister() and tying
up the three global SSH_RTL_MAX_PENDING slots for unrelated SAM traffic.

Checking ssam_device_is_hot_removed(sdev) and returning -ENODEV before
issuing requests, as drivers/hid/surface-hid/surface_hid_core.c does,
avoids these post-detach timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-surface-sb=
3-dptf-v2-0-7d845d21032c@schellhasconsulting.de?part=3D2
