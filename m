Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840565;
	b=FbNqo4VBvCdhK76X/X1W2ipcEbHi6W6Gm+Nqmfho/ZPDhxmhzDnQGIVtIJHpD/CZA/X4
	 oRtS5Ch7UzW+XZCxvRdx/M9dYqKG3O6pE4fsibXLj7qi25sKmEprpKtHtbl21TDr6RhU2
	 bV6pGHPFv9E4mk4DJ1ZjfFMZyhM5Jvpzxhl+u4TY4vX0b3yhfRwDVsQd1a1ZzXAhB/2zp
	 vS1CX82h5Za0NfeaXNVkcqBz9XUHkYQH/yghf1LtVYEsGHIsg6hq2loH2A7iOFjqlzxpF
	 8CdZ5TlsPF+jvAQymoM2CiuTAHFioQatc8RAruNmcyR4OS/oLFjEgM3etDLwz9w45Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9x61zxcPXGixIDVr6ecgmJUcBAs95GKdjlvptz5t9hw=;
	b=iHNmJPcPnlJiG0+7JaB1g7Tg2vJpqZxIWWPUuBRx2dahbJY3sBzRYnVHn65G/oIyv3WR
	 cv6mXC5j1tVyL0vEVJNzXGqlF9SbQYf2eFvt0+of+Go6bWsxIDALvwCIlZDPTaU4knJo5
	 nzZm9VK3PtNI5E4ucvxVp6+Sgd9L47huxNplKR9Za8VYl0CcH+S6qmTfQX0nykNV8a63R
	 tuSQTHszM33WoWBQNETz3x00NZVE7kOehnU4WoEQ/aN2VXyVW64/uzbth6AnK9wdPGJY+
	 IpNZ9za0Tzl2UCmafASCKzkNTsvhjooqg7So/WmQfhEjwuulobW3Kwa4LThf68AdXmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T99/qa+s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A48F606A31A
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 18:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T99/qa+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FBDA1F0092B;
	Wed,  9 Dec 2026 18:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840564;
	bh=9x61zxcPXGixIDVr6ecgmJUcBAs95GKdjlvptz5t9hw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T99/qa+sqeZBmQX+5F4gt+QjaSbP0XHXb96s1uRl1cfL1DOUHo9grfZuCachaDMbn
	 7h8rQ7mpmb8vIdZhR5oeMRtQ1UpC3UHMtPZStbFwicBdd8sdDLP7tryugk4Eqib1Cg
	 WKuGDzJcbaw8HSkh9hx2Kyyk30c0XP83qWy4CknrZRNdIFxkXxb6GupD4OuaQDvtqW
	 8Qt5gVgBi4vxD1FsUvBSWJTwKh5zICGZzN8aZ4T1ROnTbMcM9+xi9LHcTqtV/RLtuo
	 zRXtOUD+M5XECiVbQoXmfVIOPXta3Cv7Lyk6jhJLIzpdrIk36SLWMV/BddXVSbSj8b
	 pJk/vGFQFWrEw==
Message-ID: <sashiko-outbox-259355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (coretemp) Add Panther Lake and Wildcat Lake to
 the docs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <e7026f4928d9f969d2d127bf08adf51f9cad971b.1796839950.git.jm5905938@gmail.com>
References: <e7026f4928d9f969d2d127bf08adf51f9cad971b.1796839950.git.jm5905938@gmail.com>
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
Date: Wed, 09 Dec 2026 18:22:44 +0000

> Add Panther Lake and Wildcat Lake to the existing CPUID examples in the
> coretemp documentation.
>=20
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e7026f4928d9f969d2d=
127bf08adf51f9cad971b.1796839950.git.jm5905938@gmail.com?part=3D1
