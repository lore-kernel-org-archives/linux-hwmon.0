Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690530;
	b=bt+s2+Sdq6l7A1DnmTq4k7Xg64MzG4Ktv6k509k7LgDyxj5bDAvhQOoH5MhkESkNvKG/
	 ZJXpp9gzDOffHm5f6Ws2L5Tdsj/dG3lw3GEPK7GpV/A6pa647+9jjjs5GStdY5GvLLedS
	 Ct1QU8D+Uvaej/vo+9jDhco2U9ZBZiNehAv1fupiON7T1fr7GTMScBf9uQc9AcnZvUc9G
	 ENMMvrzMATUgRjXe6/hwQDWT+IxZR1ThdmGoCs5UDRhvOy6+32zl8rJ3h3zYrNFTC22cO
	 h1vHAvwEdhrWdEnr4jO0+Xo7nqkOMGIkBVro2lPklPCw1Iwd4WFeK2fITyy7GgGJvOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=41RKD/BB/qQI3F+JjRAshjfuZIV9auxQDaunkxOsuws=;
	b=vzdMTA0pXHViki19gTPOmAEeQhwfHqwFU6mD6d/2+c5kcx3oQHqv+Z0PlzxLlSPgM3iC
	 74mjZAW7MgcjA1ym7gyxaci+tgFTx8I8XG5S/yWzG6/8DZbIWFWp+9jjeOFLPX8R2hbYu
	 hxoX0eUk+s7g4YkryYKHK5TNTNeYoCw7/FPMI6RWgrtj08QPq4I7r3uUnTjMXv2VrSeMc
	 mN8Br5acE11URqeborLYnX2/gnj4Go44zrH75ynheBWajmQXNBcEJ+8a5t9arD/PPwoZ8
	 g9d2C5AGe2XIwMUJuEfe9KNTMBUGyYYZHVZoapXzp1Q9PyQU/DUWBo4ad0Fa2GMYtmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igM3Ln3m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766F7606A31F
	for <linux-hwmon@vger.kernel.org>; Thu, 31 Dec 2026 04:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igM3Ln3m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0FC61F000DB;
	Thu, 31 Dec 2026 04:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798690530;
	bh=41RKD/BB/qQI3F+JjRAshjfuZIV9auxQDaunkxOsuws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=igM3Ln3m/PiCW/rulyXDLpHIsLqq5NlY9rgu4HqGd3GmssdcvgjOeO9R26zJhoXxA
	 0n5Miv9ILREaG9H5du0ajbl25LmPODxFT1Qq85sWpnMXDEyajAmjP+o3/Px6tSCfG7
	 to/z4oSAK1+zbzs0+LcqTAwB62KuIycV0WgG2OjyJQ0/95amVM2ZGQ4fN8ebycleeb
	 NDp9oHF7d1L8a9oAeHPupRx+wZCjeN8LO8v6HvXoXuOip6A+gw+f3ptsxUUz5r8tlZ
	 kbIy48XFECjeE7jXg5mUFn0Sv4D89tdZ9+XEbPopVTwmYiH/v36XTcS+FZB+0Eu0XZ
	 CfeBwXl3eG4TA==
Message-ID: <sashiko-outbox-293564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (yogafan) Add support for Lenovo Legion 82WK
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?5Z2H6L+c?= <lijunyuan482@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261231041130.514646-1-lijunyuan482@gmail.com>
References: <20261231041130.514646-1-lijunyuan482@gmail.com>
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
Date: Thu, 31 Dec 2026 04:15:29 +0000

> The Lenovo Legion Y9000P IRX8 (DMI product name 82WK), also sold
> as Legion Pro 5 16IRX8, matches the generic "Legion" quirk, which
> looks up 16-bit tachometers at
> \_SB.PCI0.LPC0.EC0.FANS/FA2S. Those objects do not exist on this
> Intel platform, so probe returns -ENODEV and no hwmon device is
> registered.
>=20
> The DSDT (BIOS KWCN42WW) exposes two 8-bit fan tachometer fields under
> the EC0 namespace, and the firmware WMI fan queries (feature IDs
> 0x04030001 and 0x04030002) multiply them by 0x64:
>=20
>   \_SB.PC00.LPCB.EC0.FANS  (fan 1, ERAX offset 0x06)
>   \_SB.PC00.LPCB.EC0.FA2S  (fan 2, ERAX offset 0xFE)
>=20
> This is the same layout as yoga_pro_83dn_cfg. Reuse that config and add
> a DMI entry matching product name 82WK ahead of the generic Legion
> entry. Document the model as Legion Y9000P IRX8 / Pro 5 16IRX8.
>=20
> Tested on Lenovo Legion Y9000P IRX8 (82WK, BIOS KWCN42WW): probe
> bound, hwmon registered, fan1_input/fan2_input read 1900/1900 then
> 1900/1849 RPM. No EC writes or fan control.
>=20
> Signed-off-by: =E5=9D=87=E8=BF=9C <lijunyuan482@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231041130.5146=
46-1-lijunyuan482@gmail.com?part=3D1
