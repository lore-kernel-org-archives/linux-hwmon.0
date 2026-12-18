Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590725;
	b=myM+8A+P/969ntHyfll0TheqayxNSSceQ15QkHMgWYwDX2wIstKnilxCbO/1SQDtKf4D
	 /BwuvSr/4VsB/BJYeOAcE9njqdUjSFB5ofrGCTKzUm/7E4H5Hpp0/nhRMy9hnAClQ7fDC
	 3s/Hb6dFwBKxGn2zvseNm8P5fOVjIMltAEc4FR7kGFLxTv/hDnWX9uMT6BuLDk8N/2nPg
	 zqmUlPorXU50X0eTFmsI+sZ6t1JdDUeYSQaowsfx1M71w6JeQGE8u6sSUtBoDkhW1foN5
	 +F8bxUL0ToAkihhJPLs+wdOoplNy1ZrZnjtTK+lZhuh0l1YFCqE6/MPH2UUYutVfkow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KddWz2paTpCgcLgRXVWKbL8ujY5QQl9IG3WtHwwbnK8=;
	b=petgjXSIBq/BThbJnSi037pz+A2FrADF9HC/DBMxD1toQ3KAsNMpDhvS8U8+hTNso/Vh
	 8bh+6hrezqUbSzszkCgBP1gHmRJcbpC4h7QJOU12NvurMdwNrbncBu6BBAbH2K8cu2SQE
	 jKmK8qXeYhQFqHFRRUTIDanEwEbalLawztQ1tDoMRPWx9dcYlIrCChN1hKtCTgtUIiIvA
	 NN+VOBSdvErP348umr6YZ+AZ7aDwGl0dHMsFMKAJRL693tkPwgHy8dazP6fN+d+VOmyrw
	 ekJ284qF8PVH83o0w3lKwfwEc2XC9vRb7kbzrN4p0U7Dnd2FzJnxDnWziOE82IqRc6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CJH/TaOY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9465606A33C
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 10:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJH/TaOY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705181F000D9;
	Fri, 18 Dec 2026 10:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590725;
	bh=KddWz2paTpCgcLgRXVWKbL8ujY5QQl9IG3WtHwwbnK8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CJH/TaOYd5+jRPTlvYiyzLRERz9X8L3mdi8IAIswQ8eGvf/WOy99ZkstonvTYGUUY
	 NspCaNyMoSs9+5To/oXmMrmYjuaPmulc0PCUblgx0gt86lwyAcO0IjsM2clEpiecre
	 40ZSiMo/Soedrlq7l30q8lQa8mE0K9Jbid/u8YJ+b5AA17HlKa5QpI47As5+0PaLfJ
	 pVNVYLqpC0f0DNFlfWtNoPaDFv76UKyMexk8QvlJIK2uWLC4LTqrg8eHdbqbEvVOzI
	 R1yrnme5sYjblSBuznaEJyuh4Jqm4ZIqhbyz/nJ7EFVBUJmXzAGlpQi4lRE8rA8MAZ
	 gKsfiyKDfeH5w==
Message-ID: <sashiko-outbox-277357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (lm73) Convert to
 hwmon_device_register_with_info()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261218103831.1492374-1-killallthehumans@gmail.com>
References: <20261218103831.1492374-1-killallthehumans@gmail.com>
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
Date: Fri, 18 Dec 2026 10:45:25 +0000

> Register temp1_input, temp1_max, temp1_min, temp1_max_alarm,
> temp1_min_alarm and update_interval through the
> hwmon_device_register_with_info() API instead of the driver's own sysfs
> attributes.
>=20
> The hwmon core serializes the read and write callbacks, which covers the
> read-modify-write of the cached control register that the driver's own
> mutex protected, so drop the mutex.
>=20
> The attribute names, permissions and values do not change. The hwmon
> core parses all values with kstrtol(), where update_interval was parsed
> with kstrtoul(): negative values are still rejected with -EINVAL, but
> values above LONG_MAX now return -ERANGE instead of selecting the
> slowest conversion rate.
>=20
> Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218103831.1492=
374-1-killallthehumans@gmail.com?part=3D1
