Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699104;
	b=oUaVRdIgc8BNpCEPe7DjQjpT5WikHdTvMYoQ59dhE1wLxijCM8NDvZ8qatmAeaGCRr58
	 OFCNH/Mkc2ayp+bxcD0Xw8uxz1mI2KyJY861JrnsW8ctRZlfaMTnEIMbNI0rARhoATVc/
	 Xowc2EHPKE7h9qID1p6g5Rp8cVi2Yq1+YE0Ddav2PfMQctfvoVJfzjHdAKilqcMaPAqWz
	 asJANnTesXbl93oB3WC3TFuYpEJTuBTVD//N8N10fCXT0bGkzaFen28clfM5M3l2IdNSx
	 tOxdJEomu7cCGWUbZE/4u4x+lkSeC3LI5Rtq+oKo5haN1s29mu/xlK8j/fvWL7cV1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UjS0kFkKP+yDK2NVSIlQDeRHXpB3Z3Tbtp3MGX76H3s=;
	b=feXvWHxkA76moM4Mdf/6eGalGpxUogn8llDhxDouvitPHxVPDDbvcrWzV/T5pkvSTWT7
	 Q14/QOv/pqzbUNIJTSYQZvawfR16w4cEf8CoIsjnXJ9MGLNgYPyL0yzZkRIaPASpDcKU3
	 rNDnVCcnCToDCSE/ncYxo+gGi6OUfcqq8ZoQGlUzr00U5GeGSL+DqiFlMoOGVTGe3/Dwc
	 L+fCVFm/+ZrmxZ9IAEnBSxNlFuDewPjtRe2F74NA3GaYAVOYShL7zSw8X5dE+id+r5yQX
	 XNlnZw6RJWY6tZQENCzT+tl6xOoTUJeSiL+Dqsg4KWdHuLe4c8eJqm9AnQ9MMpWkGuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2JEVW3b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18122606A31F
	for <linux-hwmon@vger.kernel.org>; Thu, 31 Dec 2026 06:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2JEVW3b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815351F000DB;
	Thu, 31 Dec 2026 06:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798699103;
	bh=UjS0kFkKP+yDK2NVSIlQDeRHXpB3Z3Tbtp3MGX76H3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S2JEVW3bwQIk6hwPVw5j7I6jUzdCv5NjeAAeTs5Ua+g8Bq+Zcadi6G5Ff381Le/to
	 bV/ryfsCtsHkjVDtr35mcnc5dqq0iqNohZrKBchGqe6TgCO6Tj37TKpp+78dFSTIU2
	 YAqHCbqhxL736kjmwadUCRQAjPnjgCSPVrh7+JHL3uDSfxJhpLg18B5JzxBGdOwJxk
	 WPW984ehjjbRZ3HNelW+qYAPzj39KX6DHTnErwpEmYBDdtm9z+onz4IubPaTkQubNP
	 a6BT9lcF6WKVQ/nXEEgV3LQW0VSm/IGJzm8NX8FPHQ20PfdjkBESHRLvhbMViOmNR4
	 igofHju/SD3yA==
Message-ID: <sashiko-outbox-293641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (ina3221) Use the sum register range for
 curr4_crit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carson White" <carsonwhite060@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261231063016.831-1-carsonwhite060@gmail.com>
References: <20261231063016.831-1-carsonwhite060@gmail.com>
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
Date: Thu, 31 Dec 2026 06:38:23 +0000

> The sum limit register has a signed 15-bit field with a 40 uV step.
> The individual channels have signed 13-bit fields. Applying the
> individual clamp to the sum prevents users from setting limits above
> 163800 uV even when the sum can exceed that value.
>=20
> For three equal 10 milliohm shunts, a 20000 mA sum limit needs
> 200000 uV. The old write path clamps it to 163800 uV and the
> readback becomes 16380 mA.
>=20
> Use the range of the sum limit field for INA3221_CRIT_SUM only.
> Keep the existing conversion and individual channel limits.
>=20
> Fixes: 2057bdfb7184 ("hwmon: (ina3221) Add summation feature support")
> Signed-off-by: Carson White <carsonwhite060@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231063016.831-=
1-carsonwhite060@gmail.com?part=3D1
