Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843585;
	b=1Qx23BYJqOOUcTFDLXvLtWRkd5LhZDtRr2bVMGMt8D5IHp64Xe6OfBkktoTS5AjOYGMw
	 Wembtuu/8Zit/ikGAhi/uKfdUSzxyYKC5xyDqzz4PILn6DzFpLyWo6evQJaT3I8g0bFsA
	 DhcC918WAXqikYuKWD0qnCzmg8FigPJKK/wcp+4awHYzFSPTaAzvVZWwbIWCLI8P2I6c1
	 a02OX9OD8eaMPsTNXzjSccFgVukZ6m8fTBcqK2XC8hFdG/OYuMRD1PM9Rg6Og1bE2AMOe
	 UYOLvYhefedlIO1UZznv6FWAQWGoMjwNWO7iwBo5mAEhBHgBwnmdVNxmxoOIGp3Ow6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qn7xLqB7v0JaCTb7oB0qOGxidCO2nkXwhQ6ihIxwGVQ=;
	b=zSz6PekCbtzh76vjw58heyMEsrJhiYHPJR20AS/mjd2RgMaPqK8JXT4b80d6TisLvKPd
	 bJspMv9SCMVF+GJvaFm9XF/LdYV8XoZiW8chTgGoUhJXL5hb0uclPw9OQvZF0iizknDgY
	 h9/u/+x+eSckfj7hZG0SO4pd7jEnRYo1bQDMPVFxQM+p3FpSyRRbGaKvgpci4KP81dg9Q
	 Sho6ZJdbf7/wvOEzXx4sQQAYOjh44r/KlN6NKglJJ/poMkspsCxd6qP/MyvtJB4oQswnn
	 +ItimcETgrUivy+w3Vv0GMXTQyup/xaRRL5QenuylOegJFFABvmeM43Fa+lhzhpRFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggNJc8WH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A372B606A31F
	for <linux-hwmon@vger.kernel.org>; Fri,  1 Jan 2027 22:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggNJc8WH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C721F000C4;
	Fri,  1 Jan 2027 22:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843585;
	bh=Qn7xLqB7v0JaCTb7oB0qOGxidCO2nkXwhQ6ihIxwGVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ggNJc8WHcnHqFvg1DZP/1SEK49lUlcY29g7aW+KJQ6gp8FmpvgbBvQ3TL0RZiOhe3
	 FQHGgvGr1j5LBKqWSLolAp8tnfqlNk/O209xW4+/SGMvJwEh1aNsu62iTsUFFKUKIT
	 HQ+xKkMSJBeQjSKK/ZA5vviwTdb4nB+YbZsivqDjqfcjm4oseH0zQXcHyFvsOvzQve
	 SjxC6NKBqH1ixhS0uRgr/MpMLT+3waS/E/NMYN2J6c/VPpKea7s3csZDsVJ9FigehO
	 zj44R4AnWNo3NqH7z9anewZL1BDRTjjal5hG0pLKGi+TmMjz5Vj5SGRasGiyrWphC2
	 AEUwbUws5C9uA==
Message-ID: <sashiko-outbox-295068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (dell-smm) Fix fan multiplier on the Dell XPS 17
 L702X
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20270101224309.11443-1-W_Armin@gmx.de>
References: <20270101224309.11443-1-W_Armin@gmx.de>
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
Date: Fri, 01 Jan 2027 22:46:24 +0000

> The Dell XPS 17 L702X does not support I8K_SMM_GET_NOM_SPEED, so
> we cannot automatically detect the correct fan multiplier. Add
> a manual config entry for this machine to ensure that the fan
> speed multiplier is still set to 1.
>=20
> Reported-by: Pedro Mac Dowell Innecco <pedro@innecco.com>
> Closes: https://lore.kernel.org/linux-hwmon/CAMPEZVKJFg4WoA2rDEYX+SGEYkx5=
hfmZtqYztcsXz=3D0-M_vMzQ@mail.gmail.com
> Tested-by: Pedro Mac Dowell Innecco <pedro@innecco.com>
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101224309.1144=
3-1-W_Armin@gmx.de?part=3D1
