Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177411;
	b=x0UuZSj/GpGyo1tDK/6l2qufW6xf31ySVjBqz38xml6XwKUfePQkSBABCs/SyzFzD0SW
	 ykgD3DnEHMN4BoP1sv5GCo91ips5zeUrn8I7bEJOuIzdN2+JvGL1C3a3r+P0suDIDAx8e
	 BKCT30hYysp7oh6urGWzxMNj3VHs8kyJhDJ6+XjXOwe7V1ZML3/pevN1ZtkbkMshHLa3b
	 WeQendPbwplsexeudqV4ntd77+gidIypdtLyKhnouaqo8xujJxwCta6376VGJugB9R//z
	 /R89pewcbyBHYu1Xdnu4+gYHH2fD5pNn4jxeGExoaXqDlPsOP1KemSUYAUL4yJwQ+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GXFo27tZpaypi126thh8vepdSn2W6hKQFv+jA1L3m4Q=;
	b=FQOAnogVCoB6pncr6dCiw5qSh0YTEllO+v2T9Ywuc57Khwfo1s6/tpDAmepsd0K+oQdD
	 l9/HTM+KVn1D0co+6f2Sgxr7/WzuP/un1XxVSK8pKf4iGoDdPEA+HXGUEqN2BiKkrC0da
	 seTk4efCPqGe0Dt7CkXwUIFDYgxn9X78t5nejHr6ni0nd4VJ7tQp93BttyAZV3ezclwAj
	 iym13ypyfs+mesS8N6lbCm9+bTpiHk7UVI9j8OJvif/SGHp+RiFmdVncT4kF/W229kHwL
	 eeNjIfwIB8vB3c8F4g71OVT9ynkVOpOBdLylHDdnemqEJfjgoQSg+uSi6KutHl8un0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCg6F+P2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F37D606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 15:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCg6F+P2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C703B1F00936;
	Sun, 13 Dec 2026 15:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177410;
	bh=GXFo27tZpaypi126thh8vepdSn2W6hKQFv+jA1L3m4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eCg6F+P2HQKWFB/mlpVAISx3/BAdXWCLYAoceOl8yxpABAmgiARl7aXor89L2Xf5j
	 Vgg2YT5HYddtPyli3FwuIlkasFJQnPFuCwN6biRHrg/zq1o+LMZLZGPzyslhWnmvHc
	 hdYIGs8bDLUa8sSRlqNER3nvn56ozKx+o03ZD90EzPAuJnI3woAzN6v3nyIXJQk/rL
	 +sm3iHJgEMx4kIgfoHo1To8cxKcYB37qYvtUkOEzdo2/cFyRq7YGEGo1Q3AQAHqqz7
	 cBrqG1sxOhBeJwj/l57GHgO4QFb5rafyg7sCztP9UX1nJXTq0p+toIvLgbIT9NqL5X
	 Ot4Uf/OiIE5nw==
Message-ID: <sashiko-outbox-266917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] hwmon: (surface_fan) Expose fan1_min when
 minimum-speed command is supported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261213155048.306862-1-emfox@debian.org>
References: <20261213155048.306862-1-emfox@debian.org>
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
Date: Sun, 13 Dec 2026 15:56:50 +0000

> The EC FAN 0x0b command sets a minimum fan speed; 0 restores the
> default.  Expose it as fan1_min, gated by the has_fan_min property
> added by the platform/surface patch (Message-ID:
> <20261213055006.1963587-1-emfox@debian.org>).
>=20
> This is a floor, not a target: the EC keeps its own curve.  Reads
> return the last value written; FAN 0x17 has no response on the tested
> Surface Pro 8.  The payload is __le16; values outside 0..U16_MAX are
> rejected.
>=20
> The floor is cleared when the driver is unbound and re-applied after
> resume or hibernation restore.  The Kconfig help now mentions the
> control.
>=20
> Tested on a Surface Pro 8: writing 3000 reads back 3000 and fan1_input
> stays around 3000; writing 0 clears the request.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213155048.3068=
62-1-emfox@debian.org?part=3D1
