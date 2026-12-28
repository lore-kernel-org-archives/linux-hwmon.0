Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490206;
	b=wlOge3j0nnbTrBqIy/5Xj2z0hFayY6khi2DZUY3H9ZDmGd0v3k7gOZlc2TAsau75EP+Y
	 Ri+FOYUyGzVOWUAPBIa6yCed4hk2+eadGrJsivX6QbD7VtGkFm33TnfP1TuU8WSOWyfgt
	 s0WBSAnbqx3WyjaMHrvmtAu1h9iQvMRol0pYgi93SoMcsXCs02621AJ9xvfE527Ka+uoE
	 P8RIBXzI2Dpnitm2MpD96ZPdFc6n38Kj26leyewtpV+rSu8tT5p9bWYIoaRvbgljaStfD
	 tOe2XyzBOVy/L19VJYBXSi2W8yBdVJMoXsNp3JsMwbSOGf5Mhc/ofFtfGDKw8skGI6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ov0+1SYL2e1q+/Uh+eEpzNglcP8rklaf/qzkIfX3NAA=;
	b=hqSV58MXXB7+/XbqyIV/wQz7o50wsKKtqhl9rJGrjgF75xGC8yWOUZ6B6HtlM+o5UE9D
	 xHC2a2QYoRvGpI9vidrzr/cboAPMBo3JcPmUWTRgVk0ek7ZRqKxdd1GIkev0HUffWaHW/
	 NeKK3+CRP8Grb3Re57/8hvAoYHgQpPW3GSxnwYCe/5dIV2QXCofNThaxzmIDv44j+VM42
	 laA1eCHlzQvRnKUiQleCW2OsGyxltv+VXCkpuBiQgbcNn9g87sZaZYS4kMz6DOh6Yj7YE
	 SBnZrp7HvtI0AIietcvUsQaXaUj/VidI/lQGgwed9k4NCeY6opwyGhk6qURPp8Gabbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gA7BPAdx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2945A606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 20:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gA7BPAdx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E42221F000D9;
	Mon, 28 Dec 2026 20:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798490206;
	bh=ov0+1SYL2e1q+/Uh+eEpzNglcP8rklaf/qzkIfX3NAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gA7BPAdxNtlNqBVtlYAcwlTxJ0VKYMz3xNh+3abCUEoskoxGXxI7gbP+4GCw4QaLs
	 gqJqR+6QtmXZHmcIWB7yz02xBT8JFmJhNTXZ/7UJTUrjk1elGp864rPXUj6jUB33HV
	 Z6zyNN1LtE44P76T58a/Dn2d4HuUG8rO2WnYU2xE78lQwdWdHTI902YSEB+M65OMTq
	 ZeyMNFM8B4aN3Gu4vMYNdJFKVolGH1PHxS2fZzx/3uf7xUu2Z2rUDeyKMn2CZ7U3cQ
	 sqcBXG8BXf48LS3oIU26oMSIUeIppyH899WpujTwG/HgestEtReIE2WKEXrVh0V7DO
	 LAFT5+Eq3U6pA==
Message-ID: <sashiko-outbox-290846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (dell-smm) Add Dell OptiPlex 5000 to fan control
 whitelist
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261228203419.317258-1-W_Armin@gmx.de>
References: <20261228203419.317258-1-W_Armin@gmx.de>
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
Date: Mon, 28 Dec 2026 20:36:45 +0000

> The platform firmware on the OptiPlex 5000 requires SMM calls
> 0x30A3/0x31A3 for switching between automatic and manual fan control.
> Add the machine to the associated whitelist.
>=20
> Suggested-by: James Scardino <james@jscardino.dev>
> Tested-by: James Scardino <james@jscardino.dev>
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228203419.3172=
58-1-W_Armin@gmx.de?part=3D1
