Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325425;
	b=r073GdIlNcIMLpdPY9Z6tU/fh/9uRiKpnefeuS3nKunrPTelbGLecVve5YBr35ghnnyR
	 XS7tGHkW5iSojwbzyulef11FIaUJCuBGYGnvnjHNpjriiIgoyHP6lVehBBp6OhH/xVB88
	 8Rc2zOKeG/y2K6InlV4DBI38H4Hq0TzPDixVWbzUkS4Me1yIJ0QLWWE6j7an3i+FhihUE
	 pPk95VPw1EwPuGCSwP6BJvqCAu1FbO/CAhWh5bYcHJQrswGZazXEHuk/0RyhhFpFIfasv
	 QLmieftPEf03WpgCq2JJ7ugvvVlZsitUWF2Q+VzvJ54eMgcmN4rOEeY2pBgT8XEboIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FwzmvO0M1ffZIt1SujPJll4N/STzzXzdoTquegPnxuE=;
	b=qfG96q/u8FkMfv8eqKQCl2t8w13CmA+BPjjNTaCFHU0x0P+60u/fAjg7ZP+EehF4sIqF
	 vmcZgXBkNUW/z2Wq56ILhrXGJIsROlXiZ90C8DSEFMUrQbghwlCZKaQ+ve6Xz0VtyB1zM
	 AzY65xIL79YZHLdlppsMlcGI06+FkoesqAERILEDVdOp94UHko0rb4bQP3ZUHFSA2Ill5
	 7w+6/YA6TERe7SdcfgxfVcgNeGPbACXjjEqvArSfULlyvGWe6uaZ6QaIxrwuQ3lNRhOC+
	 7I4Dy0JMVf7pmD+4HALrpRHXn9ePWhJJDgWLSWpq8UaTRc5pDdD8R03PWEtrJdARSJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lePF+oB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEC8606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 09:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lePF+oB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D81D1F01566;
	Tue, 15 Dec 2026 09:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325424;
	bh=FwzmvO0M1ffZIt1SujPJll4N/STzzXzdoTquegPnxuE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lePF+oB+ekEwpdEnIxRg3P7HzANZQFVexCKJTA1MWh89PsOfnNyHnRtPq5FVTrnnp
	 uWNHRB3ZUV+WM3OXyMByomsYaYYZbmvXvXTqBeT0XijIey74SZqOljz6B9VAKEpzoj
	 3FPIs34QMQWsKJ4gLSYRFKgecirlxLvnMCDzOGIUSGVubmbhKm2F6JlUkn1iFFczn1
	 g2w0Mf/tRVC6g0LuF52wLUBeRRK4eo6dmB7TBTtqnGKMs01zLN9e5MVewKF2f7gh6r
	 Naa6xiuhT4Yf4QDJz0jwzhezEgGfBgYucjBEeBGwaIFL6lAaoEHI6rfoN8KDfJdfOA
	 jRyH5Ve1rGLSQ==
Message-ID: <sashiko-outbox-270269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] hwmon: (adt7462) Handle TOCTOU in fan_show()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <tencent_A3757CA1B21FE693C44DA1C45FAE727CC805@qq.com>
References: <tencent_A3757CA1B21FE693C44DA1C45FAE727CC805@qq.com>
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
Date: Tue, 15 Dec 2026 09:03:44 +0000

> fan_show() checks data->fan[attr->index] with FAN_DATA_VALID() and then
> reads it again in FAN_PERIOD_TO_RPM(). Since adt7462_update_device()
> releases data->lock before returning, a concurrent refresh can change
> the value in between. If it becomes 0 after the check, the division in
> FAN_PERIOD_TO_RPM() causes a divide error.
>=20
> Copying the value into a plain local variable is not sufficient: the
> compiler may still reload data->fan[attr->index], and the unsynchronized
> accesses to data->fan[] and data->fan_enabled remain KCSAN data races.
>=20
> Use READ_ONCE() in fan_show() to take a single snapshot of
> data->fan[attr->index] and use that snapshot for both validation and
> conversion. Mark the corresponding updates to data->fan[] and
> data->fan_enabled in adt7462_update_device() with WRITE_ONCE(), and use
> READ_ONCE() in fan_enabled() to match the readers. This prevents the
> compiler from reloading or tearing the shared values and addresses the
> data races.
>=20
> Fixes: c0b4e3ab0c76 ("adt7462: new hwmon driver")
>=20
> Signed-off-by: Syh-Xiong <1850029304@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_A3757CA1B21=
FE693C44DA1C45FAE727CC805@qq.com?part=3D1
