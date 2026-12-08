Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688315;
	b=SVH9BgKDVfhwN9f1jkSRMgjvivGPerLeeE8SSK3NIjZNbNZ5/bTRlw2QWJpUIVtjbg1N
	 zUYenDF/GXgIGPymWuLKlUIayP3zmoQvjG+wjU+h3tXtrAAEUVS9vee5V2rFCR6LGkp/y
	 ZuaRnsEiGMOYMyw3Y4YJPfFQfdwWuDlOnj89Kmm9+zI9gYqztwWTwpWSOwurWyrWn4NUN
	 q2aCnsznhpCtPF9d9O5jBuy7/vjmd7/YzgGZJSTydmvYfCH2O5jUrNA4mZEsMFor6ZH97
	 YgH/yKweEP7NZFpHs8QI4WsHwliJWpmPBlt5fSOmenEHPTHd/DDkw0taA348MFW6qzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=99A6l21bQBhTbOCHmEbraJ57ltaafzjtc3q6n9Hx0kQ=;
	b=NJSi55epx5W2eh0Az270Vq9eej+qO3nTcVmYUM76De/zaLRtTOlWz+Hv+aC6ornfJElt
	 pklcWNMp1mKh3f5miK0gPmhUQpCEuKFOci51362rI78fZdgJ+RJvVYOkkCu0A0Xq0U309
	 NuS6JLT7xZlZpIMw+9NH506mybw6SnxC1BuzpeGcOdzejeCx2mFRH6u9Fus2lZC+70jY1
	 ihbsIH6hRKQ4Q7afXOtGTSrglAFZnv77TrgNQyvs+3tRzGIAhtKtew+Rv7zg1EvQ3BLhq
	 K9uzwMqYN5qIdbCVz5ZCo9RUEDaCX7sXTFfM6PczN1KaB1OJ8lHGcHMxg6fyj9f22oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZ871HIj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE531606A31D
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 00:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZ871HIj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5520F1F00A04;
	Tue,  8 Dec 2026 00:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796688315;
	bh=99A6l21bQBhTbOCHmEbraJ57ltaafzjtc3q6n9Hx0kQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eZ871HIjUDLp1lo8TJWd3i/xgdnRypIh8LMiGrk63d9HdePPUku6F5VNtr3GEE9fs
	 N/ds+e6Yoz0HtQ21ikC7c7xdIjPHIYpGxWT1h7L5wRWRgcJHvNKSoTF+qF0yxIbkSN
	 YM2vV/Gxmb0Pz/IbdXW0Zguk9c8OYHXp2UyuxuTvHFc8rkieOs1AM3wMhzY2fjAVSM
	 WoX0UYhoDTPRR8Z8RZac2vNaUKNLGlkg4tq8Jupv9HnwOhrNOIHeYXO1h0DW8++T8g
	 HWGYeUYvTux26HR5mI+HrdgEwKWJMVUKNv5hjNqTnu7jeCd8WdhpIPMfP4VBq0j35m
	 c33pigperM1IA==
Message-ID: <sashiko-outbox-255430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (nct6683) Keep the manual duty cycle if manual
 mode is set again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomasz Bojanowski" <tomasz@bojanowski.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261208000115.37425-1-tomasz@bojanowski.me>
References: <20261208000115.37425-1-tomasz@bojanowski.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:05:14 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

> Writing 1 to pwmN_enable of a fan which is already in manual mode does
> not write to the EC, but it replaces the duty cycle to be restored on
> resume with the current fan output, which is what pwmN reads. The
> output may not have reached the duty cycle set in manual mode yet, for
> example right after pwmN was written or right after resume. If
> pwmN_enable is set to 1 at such a time and the BIOS switches the fan
> back to automatic mode on the next resume, the driver restores the
> output read when pwmN_enable was written instead of the duty cycle set
> through pwmN. pwmN_enable reads 1, and pwmN reads that output until
> pwmN is written again.
>=20
> If the fan is already in manual mode and the driver has a duty cycle to
> restore for it, keep that duty cycle. Switching from automatic to manual
> mode still sets the current fan output as the duty cycle.
>=20
> [ ... ]
> through pwm16. In the last case, pwm16 read 146 when pwm16_enable was
> written.
>=20
> Fixes: cef9eddf41e7 ("hwmon: (nct6683) Restore manual fan control after r=
esume")
> Signed-off-by: Tomasz Bojanowski <tomasz@bojanowski.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208000115.3742=
5-1-tomasz@bojanowski.me?part=3D1
