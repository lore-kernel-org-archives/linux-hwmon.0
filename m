Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421409;
	b=yBOITBV2sutl2daSqxAEAaYEweX7ube+41PCG+HS1R9x/fp/DKl3KDYg1XPm/2RYKDgf
	 n9KzImDfwKU/IPUwN6lYoPGqjJcCXy8A9dMtYBtsNpDwLQF1vtmjZGjPgrXF1RzkW3PgP
	 TZZ03aeDlclVUuI84h1BS7BL+Bwo3EslNf8ab8CQAfdGlbGQVqO90upa69PzWiF5EEqmk
	 JDkv6WHspLcfTC6dqq9IAJ22BqHj06HcLE/UETHhDznx0wEK4Q9QXua8DB0oFOKU35hHi
	 LkC4nWzms8m1pLsqzVWBaurwWggpl54HRAAHsnEk4qsV+BWzPsyilAhyjKhGrmemTtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CBHeno6GUiBa2BJMosAP9uXNauC+Xb3gXx/Ee0odAc4=;
	b=xYto2ANDjKmDNOKRnovAratyBmH6OS/s29sQRF4kkwUVQN7onN2ZgEe+jLrNsPozx5u+
	 cveYeu7iIG+xDJg7jhqwk5anEVoNV4s1S7zid43R2P/JfQOMVqRMKMixphwyYLayYrNLI
	 5cWiUG95ZZXTyaV7QKD+COXFmQdCd6PahTmZZN7aU9gIl/H+HMhocDkBqOYSrG8j58kfi
	 /rLqW6ZLkP8o5ifscs7MeFAt58mBFIPNaMczU7lvogBUY6OVP/xOgivSXswtRafrT0Onu
	 PFeZ0TTbgmLsAtDqnKHrOTEDHrBzLza2frjYzLhBXCd9uebZVl5Zmsbb5ExEwgX2ncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0QlNcOW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C4A606A322
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 21:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0QlNcOW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442521F0093B;
	Fri,  4 Dec 2026 21:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796421409;
	bh=CBHeno6GUiBa2BJMosAP9uXNauC+Xb3gXx/Ee0odAc4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=J0QlNcOWfkagf1XyvMdl4W9y7RlaytyfX0ADIEqjxS/i8XZueAvZobmtCLu+GhrML
	 /tbzzJmzIi2Z5U/LVVqXDlQiVmgb9AdhdLv+/ZljoVTzEju5qb1ps+1EfWdDkdjfhk
	 CqwY8gncSdnm1AZaiVirQVk0mz8zmbDErlAnBFpT9nXBV6aAXYcbEZoWD/D+puwnmZ
	 rH22jm8HegGIKOZcAMuMZr+e1TcWSyYBfSgPPrfVal8OB6ZOKdWwtpG4RuQu3Kkkma
	 7OwAGmEUMThjRXkxRklU0LIo/zL/3Xd85DyJafDR0pMDZ2QVfU66mcr/pz/hzm6JKV
	 jp5m0mtPJIU4w==
Message-ID: <sashiko-outbox-250713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (nct6775) Add WS C246 PRO to ASUS WMI monitoring
 list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henry Burow" <koinos@posteo.de>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261204215312.37584-1-koinos@posteo.de>
References: <20261204215312.37584-1-koinos@posteo.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:56:48 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

>     The ASUS WS C246 PRO motherboard is equipped with an
>     nct6775 chip. However, there is a resource conflict with
>     the ASUS WMI interface.
>=20
>     This patch adds the board it to the WMI monitoring list,
>     resolving the conflict.
>=20
> Signed-off-by: Henry Burow <koinos@posteo.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204215312.3758=
4-1-koinos@posteo.de?part=3D1
