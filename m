Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870501;
	b=Uyft/pvrvDQaoKmkvMGtDWs70oOcyPim43m9wGwaFmeDQxvszT7AEyA7GXEQ16AG5ZRd
	 ssMBX5wLMeTY/Kez2N1OdZi8f/Ej+Ffq7VNZTMSB1bJaMRZScOojux3jm65XUVYa3vVsB
	 gH/+yuO28aWUiJLXvjsemKo0hF/X1lCB3Jg6IRacbZDzEPqEXKlv9KalsNm1T152o76Va
	 ajuOlKmc3+5zrztSKV1Jrno7ikTROLpKWadWOEaZQ3mw5G9/cnmjh6iFtjekMD/hdrUPE
	 430V4DzTjliY6VW+m4GkNJ8tEVjWUz4NNNUxyEFMRU7AGHwghbaC+MU+7AIOSk5Dhaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DfAAfC8cLy41bgeT2iw/fO6diJetlaQw/+vCtpVnzTQ=;
	b=wkqZh8CdWdA8eyEAt99oks445jERsYd9em6VSQb3QkFu8DCQam3QJEk072g4MYmFinWF
	 JW9nm21M9LCfnWkHb0DgIh7GJMbhfPsLN1VhnnNx8ZhsBwZpacXFvZoU/e7Lj1Vsy5DYG
	 TVYhkBSbhu0xMJ4oOpn3gY+Wsp2mcX7kljcEIZGqXWt/F3PAoU3iUQ9q71hAwXd9AzDVa
	 e+HWk0xh8H8APDqyFnzdZSQjikRJgXC4l6BLpStNzLQMj4suQnowYRxan5hzWZmg2uU+6
	 EUPTbvY9NwJ6Alq/cW0bPqmI9/DhQlqmMqiXRVPnnjM5kfDsFP/r/rQgM2Eq2PIJxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlVSOenr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC7D606A31F
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 06:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlVSOenr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EBF11F000C4;
	Sat,  2 Jan 2027 06:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798870501;
	bh=DfAAfC8cLy41bgeT2iw/fO6diJetlaQw/+vCtpVnzTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LlVSOenrQv5F2GXpnCGUWW4UWiKu6T6WzBv3QqO60vGTWbWlzfdmuhnVEsL8LPFzm
	 W9jBCh8E+2116Fiwrl2ErMZf08dhkFVG4EHMY6VBPvBChWYKnTvDPbyFlmVegazSjE
	 +EOtL0u7+bcxu7c4PG7u9v/owi3Dct0WBl38aIPbXcxON2Rd89pg8oOJ2oa0Vr4Vw5
	 PGfgG6UErV1IxfX9Ra3nZn2eC4mesfSNoZUUA5BnTWddIFVaewRvIscGrM8M9HIyKC
	 b1fiSIvcDAgbbLy1pCKvQgB7fAyn6TD12aWUoe5np6o28ezfEb+7AUFWjQBYFfpjx7
	 filvApQLTQ6/Q==
Message-ID: <sashiko-outbox-295204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (sch56xx) use guard(mutex) and scoped_guard()
 for locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Morse" <still_@mailum.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20270102-hwmon-sch56xx-guard-v1-1-384bf51f412c@mailum.com>
References: <20270102-hwmon-sch56xx-guard-v1-1-384bf51f412c@mailum.com>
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
Date: Sat, 02 Jan 2027 06:15:00 +0000

> From: Joseph Morse <still_@mailum.com>
>=20
> Let guard(mutex) and scoped_guard() handle unlocking the bus and
> watchdog mutexes automatically instead of spelling out mutex_unlock()
> on every exit path.
>=20
> Signed-off-by: Joseph Morse <still_@mailum.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-hwmon-sch5=
6xx-guard-v1-1-384bf51f412c@mailum.com?part=3D1
