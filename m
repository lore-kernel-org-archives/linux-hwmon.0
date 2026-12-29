Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543643;
	b=zrgOvR1+iLdKVAJYLyX306JHlgeIQmeJdpX0M1uSvrYQ6HDtDjSu86bjK+uRyNRE4YcD
	 AzNzHHlY3MFOPwd+QHB5zQf/aMsMVWvRw7BIkDQyR2Jq7+Z2MWXeVP2chUPONVkT45mUv
	 yit6mjT42XiB6s+kVWDp5sDzrM7EYcQ6YJJ7HBkba4lL2xmiaik838K+g6DWDv3qBeyrB
	 bZneasS0eHNhB0fkeJ0RL4+4p1pjQUcAEwUuGhHaI3AAYOzGAY5hNBMaVo0SX7XK/N9jH
	 6FPrbMV2MheennbLB9FQ8NF8nKkpERErJuPQfR91PiVKehs8lVnHJTUmaSTeslz9ukQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543643;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7fA146FFV+x9co2tAJADiKgeY1AKe0lo7PepsiVpTb4=;
	b=qQi7hdcDuch50OF3RuBrix14NVlKFm7kmIZnV12gPCEXzYjKKL0+jUUgFGb7giROfBJO
	 3k1GugoPJXztahWU2KxQUZ9e6oxbGQmlD/FGSqIoKCfqpo7cPY2oukBH4TE96uE4gRAuE
	 0nwJso0MFnA8o33sfisFiTPN1hF1MxPcvBl83EfmJvTiBmBaXhHVWQEf/7UpCctxpvMV7
	 VpxHK45BX6mfB3Hr5jZF3hiL187a3rcLLwXxM+HmCg8Ac91i7gkZLBRbJ7QntP0U42dap
	 1ILlieLnuZapQKd6FU5/WaibYOv6ARmOlVinoI6hxK699MvBiY8jddzEyv4zQ/GUgpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwoEXZ2l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088AB606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 11:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwoEXZ2l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5BAC1F000D9;
	Tue, 29 Dec 2026 11:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798543642;
	bh=7fA146FFV+x9co2tAJADiKgeY1AKe0lo7PepsiVpTb4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IwoEXZ2lzwvz7WXCLNu1NCT98n08YRviwTI536aS9hnEA+7E8y3mUzEAz/VCrTUCy
	 Kp2Q35rELs9mw0bumnZ+vgFOQ9XMi3nHokLvwPjdrk1FB9PRn6zw8YU8/nFJkwjuQt
	 03sD/HKO89YMTPKfv1jfHsWVfvotqJgtmXewGmcUkEki162U9fZ/fmvzlGysZ2kRJu
	 L0RDiclq3MJjkhy3HtCqhBMEiEzYRgwvnQmyam3vxMU1Q5rddbeNbcCYBs8r/RXINN
	 K/ZMaOESItylQ5kDub6Yyp2fUXWBfQdF91qxyxDzlKeSDQKu+tP41NGypLJAzr5VCO
	 olQPd+JSAx0tg==
Message-ID: <sashiko-outbox-291412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (k10temp) Add support for 1ah/68h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony Roussel" <anthony@roussel.dev>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261229112323.92753-1-anthony@roussel.dev>
References: <20261229112323.92753-1-anthony@roussel.dev>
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
Date: Tue, 29 Dec 2026 11:27:22 +0000

> 1ah/68h uses PCI device ID 0x114b. It only supports Tctl.
>=20
> Tested on Lenovo IdeaPad Slim 5 16AGP11 (Ryzen AI 7 445).
>=20
> Signed-off-by: Anthony Roussel <anthony@roussel.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229112323.9275=
3-1-anthony@roussel.dev?part=3D1
