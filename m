Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034815;
	b=xneKKEvBdjTh1JkgXYQOuIekCMgm81b+hcvIWm+mQTxkeiXHG/1jfD3H9edjAKyeeEUb
	 EJrt3YPGCuVwrqLNjjDyiTDUYNu63PBg5PnKOPoYIjU2vGuk4HcnuqUSiGFz1w7U/Mu3E
	 kXxdfhWegBvLN6CxHQUhiCdGqG8BiYHAZzqRRmqy6aIIPbKBIElEEtDTJLU4/7U8yV/lN
	 oULQ25VrRn1WlKOGIFtQg06cif/BBJx5YMT4U48bALR1sTHbHGGaGIy1wLHwiwc94p1Lt
	 M//dpH1jCY99nIkF34qiaB6e43B2str9LtyM6P5cg07UcDtDgt6dGg3zEM/fvnFJkIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KHOC1yGVAP/9y9HN0nZ4I/VFQgOanN+dxF4EYE8lhaE=;
	b=EvQOE6GIm9DaHfAaKajFLj5WqBPyiPiStBmNZGr48Y//TGgId0IHAbFMnFlRCohufFti
	 Mv22usOTfvSFBuLnSg4277C/zBh+fpAg2WeAjHNIQEtGc/D3ICTWUHh3NJMaT80arDULs
	 vj7HQSXWb2Q+Wt2Go6LQg3QfnJRRgQAHNEd5+ZOQr9RwfWu/U5lZ9cEHLnQhIFrPjCU80
	 iHoCrkRZizHonCvbQDS/L2matm/vUG8OlJNeUYlubjMCMgpM/7qeFq6s2Bb84Ff7shYHp
	 KIGmXieLZ66ncGsJZrnbDvQ3poZtYDSxLvE3ysSLEeiCqNhZvK7nmY0l434avd+j/Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1EidtUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E68606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 14:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1EidtUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C067E1F000D9;
	Wed, 23 Dec 2026 14:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034814;
	bh=KHOC1yGVAP/9y9HN0nZ4I/VFQgOanN+dxF4EYE8lhaE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=k1EidtUEsWzDScVzkP8q44KOCbrfHAltMMtzYKMq66QQ4TopMcbbZYd2JmIXF9OdG
	 mGEsHozFm0WQJhrbf1OUNPQlZZtkjAAyixRwtALVp8GXWxHyV/In8qJGtHcu3g7LDJ
	 FaFb5SXALS+/f+lHNonVYe7X2wqenZ+Ej3l24zFvedq9Lnq0XqVGbizPw7FpXGJNkB
	 UqFJ60sN/TJxNx9/A2gLHK5Z8Y9ojHRVn8KqOD0YIM/QZy7MXcQAhywIncwhzysTJE
	 qXmhiBemJB0iZZ47haZLMV/aDo7eInUI5PpBpVIr1ukmPtrOnee7JofgNyxiLWpJE7
	 jI6OlJfoTbI2w==
Message-ID: <sashiko-outbox-286274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (core) Demote "not attached to any thermal zone"
 message to debug
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261223140355.10304-1-kaloz@kernel.org>
References: <20261223140355.10304-1-kaloz@kernel.org>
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
Date: Wed, 23 Dec 2026 14:06:54 +0000

> With CONFIG_THERMAL_OF, a hwmon device that has a DT node and whose
> driver sets HWMON_C_REGISTER_TZ logs one "tempN_input not attached to
> any thermal zone" line for each temperature channel that no thermal
> zone references, up to ten for an adt7470.
>=20
> The sensor works without a thermal zone, so use dev_dbg().
>=20
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223140355.1030=
4-1-kaloz@kernel.org?part=3D1
