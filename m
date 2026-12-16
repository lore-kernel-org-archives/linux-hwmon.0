Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386539;
	b=if7iXhD1jyJV7vFtEYLTRu9HQOih/LVYw2irj4MWVJKSYfKx2JZuYHJJxjXnMolg2+Dt
	 TO4rBXixG8Vutlr7jfP7GCoLxc4iS+rt1IRtk5GuQwPF+ZQzHLWyq9R1138fu53PPl9Vm
	 2Zzebty8Ep4vQijIMmklV7oUDnkJzh9bbXBXJasXutC3CNIw0zOaxl/abmXB3FY0KjOn1
	 xAiYSmF713ZpOL8DHMen6I33LJvWT9j+h2y+pGXVZP4CxyLkuwYuG5NbVJWximOiKw2ow
	 IFsznumBPKxooBbwzEQL1G3ec7NRfcWTNRiFxR1zI//FHjuJkIvVF4XYAf4Ta2evpyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IITx9lqt99TJrnTwkG4SUJDXJhofywSiSGE0H5cs6Cs=;
	b=A20EhbsPOLJDqbkYSnwcBlea773HCnM6liM9I7TVziY1uD2jRvy1v49O8l/rAWCqLMEw
	 4xcbRflAVhwV0rtVMietkgADY5gRjkDOVz9Pa9+CTwC4cl/ymQSXnbs/ERT90UtiJwX/W
	 vNCNk1PtQHXhY93sB4ye75VNLQ1Di/HNW18O2ABFoKk76AiuZY89OnMsJ3G1SWH44CVc3
	 ebbLhiZnz7I1/WyMx4eP2Riq2Yzjx80Bp1nha0KHOAG7YDvcvKSSuNvDOfZSlnuTe3/+k
	 2A6M8fA45+IlwqlcRhbV3FZsf/xJuoyOAmlBxthTlk+v13xlA6cxbyPE9E2UlUdaudA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qos8P753;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A912606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 02:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qos8P753
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0CC31F00936;
	Wed, 16 Dec 2026 02:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386538;
	bh=IITx9lqt99TJrnTwkG4SUJDXJhofywSiSGE0H5cs6Cs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Qos8P753j7z2g+nwITvLCyctFauPK3+1kIwWBJ+VjGEYyNrClR7lx3ZCuGGIoP/L5
	 bRdcB4h2iy4ifrtasLMeaJq0Pfhr5SWJhQnFepTpvrokQCa4moTIiOKeHsr15hOU9t
	 rKQ9dwNfsGVP9+CeErz9zl2Zh0XUcJf5UT91zI0CtO2vH1gl89SF9SAyiFVOV4bt73
	 gxxHE5f+GnfeZShevyfUyJYSrS/ms0jLDBiy42FbLBuCRpKCrMGfYUic/HMAKOk1It
	 7bO7dyOq9DOExcfAg6mv5FbtilIHevYRvB1rwZe01/n+UsORIkadAOsUxPPYoBeRqh
	 InGN8zQ+Mt7xA==
Message-ID: <sashiko-outbox-271847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (dell-smm) Add Dell Precision M4800 to fan
 control whitelist
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261216015918.8878-1-rosenp@gmail.com>
References: <20261216015918.8878-1-rosenp@gmail.com>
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
Date: Wed, 16 Dec 2026 02:02:18 +0000

> The Precision M4800 BIOS (A26) handles the 0x34a3/0x35a3 SMM calls,
> which switch the EC between manual and automatic fan control.
>=20
> Without the whitelist entry, the driver falls back to per-fan
> "automatic" state 3, which the EC on this machine rejects with 0xffff:
> writing 2 to pwm1_enable fails with -EINVAL. Writing 1 only sets the
> maximum fan state, and the EC's automatic control undoes that within a
> few seconds.
>=20
> With the entry, pwm1_enable=3D1 keeps the fan at the requested pwm value
> (pwm1=3D255 held ~4900 RPM) and pwm1_enable=3D2 hands control back to the
> EC, which then stops the fan again at idle.
>=20
> Tested on a Precision M4800 with BIOS A26.
>=20
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216015918.8878=
-1-rosenp@gmail.com?part=3D1
