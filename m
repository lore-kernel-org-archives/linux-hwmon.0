Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049714;
	b=IA55hpCxeJy4H0oMHKd7PR2sR2JyVJgy6n7yoYOaDA4Nkhw3D0xu87wVulgePh7hSNW3
	 7fm/TjbFPY4oPZdpjfrShSubLOmkRhCTxKbAvdoZkv7E1SF6xz4vJxWSWNS1To5Jrbktu
	 UscBpUSJ2npBbESSuPt9F+WGwnBsNTVUlnvrsO6MJk/z8nL6xjEC8HLpB8TCmoaK+l1ll
	 DdSXoUb1P6/kYu/atXUhTlghOZRmzc/QNQBOk8sU3SuZcHDqfzWcIQuJrMjvC9aVne2Gm
	 +bQAMaAYJ09hlD+GE7rlqCVUUD2pVSzWSS0O6Ab2psNpv8LCd/tp/PqRLsPZfz/4Ozg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pZY+7X0G4hIDjRhonHh8XrqZenj4u/FFdEvazeVkIyw=;
	b=g8ts7k1MlNlf0bEgLkcafHE6JeH4i4sDpI6ifE7tIxQnudV43vSy/U8OpkU8fBvivU0L
	 GBkUOgOOep46B7wWJncOi6/fNKIlhTZwk4kp/R6wjYyFyCJKsoQAYQHGhMF/frZAd+5Vf
	 ThIBn7NC7i+UsB2lIzu4oSzQAVMb5xjqn4enJz9L7nYqR2xoJUy25zMMrnfuoK/H9fBX6
	 N0ctuOi5Prjy5vbrzWZ3a2I2H9VdSXtSss6ajXUpj863ebJ95DzdXGMixtdHn1IOzsVZr
	 Isr0Olai3vjXIlL9WhKooJocyhZRu2aDTwxhUETtvgQe+z9iffPyBltFYKU9DkYviZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2DNoRU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D402606A334
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 04:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2DNoRU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BB7D1F01566;
	Sat, 12 Dec 2026 04:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797049713;
	bh=pZY+7X0G4hIDjRhonHh8XrqZenj4u/FFdEvazeVkIyw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=k2DNoRU7iUP85ZjnRfJmHh/iXt2/cLSJm+qI23iZIRf410nBEj5uf9duTdTNYCa2r
	 d9iVjuV4y5VmgenY3JYEQF9HdgxVb6opBnqyoweeQrWUzVX17eFqaqGJ8J/apkdJXr
	 WlRdivD7WkvsLpBxGoWTOANnnEJcFUAu7/v7Jq4+lL29QwM43W56p0cGFH6nAjwo9c
	 699rLfvaGv/jnL8FZWk4AGJ3aDuG4N+TIDv1KYNhsSTovnuT93XeXieKgn2XhCn5LL
	 FbaffvH3NuomflfbOPC4CU/th5ibfF++t2f3BEQfdnvS5Ue2FuNsH1XXWr2GWww5hc
	 hHz83D8w87WMQ==
Message-ID: <sashiko-outbox-265010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (aspeed-pwm-tacho) init cooling device before
 publishing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 04:28:33 +0000

> aspeed_create_pwm_cooling() publishes the cooling device to the thermal
> core with devm_thermal_of_child_cooling_device_register() before assigning
> cdev->priv and cdev->pwm_port.  The registration reaches
> thermal_cooling_device_add() and completes device_add(), so
> /sys/class/thermal/cooling_deviceN/cur_state becomes writable while
> cdev->priv is still NULL: cdev is a zeroed devm allocation
> (devm_kzalloc_obj) and no other assignment writes cdev->priv.  A write
> to cur_state in that window reaches aspeed_pwm_cz_set_cur_state(), which
> dereferences cdev->priv to store the fan control value and crashes:
>=20
>   BUG: KASAN: null-ptr-deref in aspeed_pwm_cz_set_cur_state+0x8b/0xd0
>   Write of size 1 at addr 000000000000004e by task sh/81
>=20
>   Call Trace:
>    aspeed_pwm_cz_set_cur_state+0x8b/0xd0 [aspeed_pwm_tacho]
> [ ... ]
> window without changing any other behavior.
>=20
> Fixes: f198907d2ff6 ("hwmon: (aspeed-pwm-tacho) cooling device support.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212041915.2913=
945-1-yuanfuxie@stu.pku.edu.cn?part=3D1
