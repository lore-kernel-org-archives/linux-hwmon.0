Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169764;
	b=s+y/cUaMAnioafOc1A2q9qpbROY+wa8+DsY0+s0EcOekjeUF2XRoXChdkVDZtKDjHgy5
	 YhZID4PWFullU4I5hbdkc2eNbVvKx2pp/hDWoQkovr8Vi54t4Jp5c4Cf9Xp1LeDxyKlmC
	 Myomwpgj6Jnb3LIYzRRrOrFL3FPicagzlEA9815jCp0hzSOeBqT/o9IW1t/dHgpeRhLhr
	 r5WPcjBwZWm2SDmIrKPGlfBBomvITYq4DhoJnN8GTgUETeOnSaikwfaa/nvv+c77eMj8F
	 FqBvEVjf5A4+T+xMebavTJtqiattuU1CUgTTJEGb7jCdl4bRSg9hYZJ5GpUfyaNIGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=snOekBTttL2OcMqNdp6HT4X/xA2MObSE8VZdFOe064s=;
	b=U7gUGhFVQpGSjEVd4qyfIkQ2BG0NNKjSc8EUMGYuUB57Toi0lv2eHtX2G7gY9K0SlMkh
	 R0ZvQKc+oaRkoK3jj4oH+KIwDjwmfhocLxOctkRR039Urf9yuhmq3X+c9ZAdnv8v4AN5T
	 eKQXO+PUsw6qlcuXaypIxIjoz2FilIu0oooUrbaVnuy6S4uNg8BC14b9IR15mwwob3IcM
	 wb645mX+yzGcz1KetLgMeR8mYRmt5Ix1z27h5aArZmKH7gdk+VlP75tT+TV8+a/VugENu
	 3ql/s0utLc9QcvXBt/aaDM25f1VsxAVKUcDaCTCcrx5u50MCG1CBn8yr380mad9jdCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kR3WNxS0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D00D606A31A;
	Wed,  2 Dec 2026 00:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kR3WNxS0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D033D1F00897;
	Wed,  2 Dec 2026 00:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796169764;
	bh=snOekBTttL2OcMqNdp6HT4X/xA2MObSE8VZdFOe064s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kR3WNxS0ylVod/enlj/SHFWzMxExtR2czk5x/pc2DpmthcI44Q3Uzfx8OB5zvJZsP
	 zUJgmMsjKPsX+qqrmA41x5ROjtQy/fmUcFL5hyQiSrXpbn8qdJBs0SMP2GX3rcdQVX
	 lOdBdlfVDQebwi9SIYJZIUJrsP1IMk+Kdxy9oUUvEcPCqqv7Kr+Z7JsJTluoY2MBNM
	 ctS/ycz0/LFEaN3Oslmu+Y+xQw1qb8ENv9lVnndhiQt0qW7Vf8Gbk4MoItt4XQChlu
	 skwujQJmSyyewbMmyweIad9DXSmS+WriYjqtaFvJRnXrYsGLoZUZ+bCx5UGnyhEBGP
	 0elIJ/QGOelJA==
Message-ID: <sashiko-outbox-244441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] hwmon: (max20751): Add support for MAX20754
Reply-To: sashiko-reviews@lists.linux.dev
To: "Debjit Ghosh" <dghosh@juniper.net>, linux-hwmon@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201235128.2800551-2-dghosh@juniper.net>
References: <20261201235128.2800551-1-dghosh@juniper.net>
 <20261201235128.2800551-2-dghosh@juniper.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 00:02:43 +0000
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
- [Low] docs: hwmon: broken max20754 toctree entry in
  Documentation/hwmon/index.rst
--

commit 966f7c3c803bb7db9f03335afeb7092a417db04b
Author: Georgi Vlaev <gvlaev@juniper.net>

hwmon: (max20751): Add support for MAX20754

This commit adds hardware monitoring support and documentation for the
Maxim MAX20754 PMBus multiphase power controller to the max20751 driver.

> diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
> index ddfcd077d96e7..f6b489260b30c 100644
> --- a/Documentation/hwmon/index.rst
> +++ b/Documentation/hwmon/index.rst
> @@ -173,6 +173,7 @@ Hardware Monitoring Kernel Drivers
>     max17616
>     max20730
>     max20751
> +   max20754
>     max20826
>     max20830
>     max20860a

[Severity: Low]
Does adding max20754 to the toctree in Documentation/hwmon/index.rst
break the documentation build?  MAX20754 is documented inside
Documentation/hwmon/max20751.rst rather than in a standalone
Documentation/hwmon/max20754.rst file, so Sphinx will report a missing
toctree document when building htmldocs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201235128.2800=
551-1-dghosh@juniper.net?part=3D1
