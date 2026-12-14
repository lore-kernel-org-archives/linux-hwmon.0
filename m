Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225195;
	b=hnB1x1mLSawfqNMjtY48PdatEB/L0IXR25dX9IDXwbSdnuKDb6nHXKUqIHxMkAxbim7w
	 F8SDN0yPas70KKzoccjXkPQAikqyGCcF+PdeEKBr0+WeHiuTA8HB6Ot4R0HJueKGLxQY+
	 yC1p/9/GoCcD4TkxviesE7wKjkE9QqpCIzZ06HEWHh/4nXQ3sfWh5To+Me2A1i7jFP9JX
	 fm+LfKCBULLgUOpvoPzoZkdu65pv7roBWCvOllsh9NGOjy2vI4l2td+py7tSWVnA62Qh1
	 tOGJJITVUYJ7fHUdgQwQ/BUE4oAUbjGyiY/GD9xm+V/5pxe5D/a3Zrwm/tDlpQlizbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225195;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4Y1S2l9mbBdpg/jTL/bZVnpcEKAY8m6OeVEeSbswAgY=;
	b=KrfTw78xSCHydSWuVaTj2gNdhU1zjfYoBjKroGZVONKf58J9FTM+/Pd4mIpGvkFUDvIT
	 mUUwK94evsfhLKVg+IbgHWCPYO3kRAiNyGmYpxb/A9jxDtEQRqgjBGU8kYG10071aZQwB
	 sd9tL/0CpRV1PFLIUfUR5QCuwqbOv3B/GXwmvyp/8qDv4ANcV/d7CtOFmOwMVegZcqiIN
	 rpMWwtOnSh1dnLU2Qyc/FdIaPHhTrWjQoQsBLi+z8vkxnOYSCJkCd01ob/1Xr+MvFnZ6k
	 BWil9+fzblRj3ju5a6biVjcsDQmsZy6Oo9eeTJXlx9HuBufXt3DM1v60/3xWl/bIB9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOlXtbz3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7E3606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 05:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOlXtbz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E112C1F00936;
	Mon, 14 Dec 2026 05:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797225195;
	bh=4Y1S2l9mbBdpg/jTL/bZVnpcEKAY8m6OeVEeSbswAgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LOlXtbz3AjkfVnGkrkmWGASNvPhOP43kab1o6GadXcp9glb9FmMZJfBCkl4shtneM
	 xbN+LVuivMoIFL+q4rqHe8C4LMx6w2fMeOpH320vT59ZdAbp+fhVIc9h4KZuBX9A3p
	 QO/57eK5lY/SiphfFD05671ypQmayl1SR7VOuHw/xllqNeevXpHvRVHAgYGliSMyQr
	 cD5BsHvVsoqlSM81GjirgumzKrMR0e8hbR3xwYybRS35CjEPnim/UECrzD3h/N1qFc
	 7m+3459riGiNmfEucUhSdgKQsvPo1y4SamVPMbpezSKq/jk0UY3c4FhJM2yG8GGeLV
	 IiFmUgiXEIxow==
Message-ID: <sashiko-outbox-267823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] hwmon: (surface_fan) Expose fan1_min when
 minimum-speed command is supported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214050526.924043-1-emfox@debian.org>
References: <20261214050526.924043-1-emfox@debian.org>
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
Date: Mon, 14 Dec 2026 05:13:13 +0000

> The EC FAN 0x0b command sets a minimum fan speed; 0 restores the
> default.  Expose it as fan1_min, gated by the has_fan_min property
> added by the platform/surface patch (Message-ID:
> <20261213055006.1963587-1-emfox@debian.org>).
>=20
> The EC keeps its own curve; reads return the last value written.
> FAN 0x17 has no response on the tested Surface Pro 8.  Values are
> clamped to 0..U16_MAX.
>=20
> The EC cannot read the floor back; fan1_min returns the last value
> successfully written through the attribute, and is 0 until then.  The
> floor is cleared when the driver is unbound and re-applied after resume
> or hibernation restore.
>=20
> Tested on a Surface Pro 8: writing 3000 reads back 3000; writing 0
> clears the request.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214050526.9240=
43-1-emfox@debian.org?part=3D1
