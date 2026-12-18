Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608067;
	b=MNGI0S2f2+pOGf1xf648lwrRVt4mp6tyT/m7ES/Xm406XJSFNlrgaGaCzWMlQxA/bTjo
	 NMUDHObVkeIdW15s17rPQlM1z4y0eDpYjToOO6dSuTXWPO/9sHYPITR2Utsky4gScCnCj
	 N7QrCk8Whx+kojQH5HE3NBTS/PP4Z6JqtOaudg/sg/w6bFgVkt//CkekMeTT2HxgAEobf
	 mkIqyqRHk+Ojngjkl/7IjWBmpqh+sEELkLoKSgY0xeAGQ6arMMh+8PKUFxVMsqa2E3chO
	 HwKZ7+uW8N9kT/ZCjZoX69lnFwkFtEDRGVEXMyMKSraDCkUuCNi3Y3Q/pazlKg71b7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SEi2D20ZZiNbvtWkReFs0IO+PMclyDWlAXY+MtiLt+o=;
	b=zlA1vGAjt+S9tlggxND3H0OF1iQJrTbXlIcKKZ4yrrMY/Bmduz8mg96E13D9fp0F4DIW
	 S+00puS1tSVn5vWE+E7okwsClLCuJO+uvT5UuEfk4UM/pSTfnbFLcGxHUzxGsKe48/KSz
	 8i9kMoi8vB85TMbf++amxbAAs+T4ZgYRV1tMZ31VVDnXdmEZqxArIvpZnrcc2hBBQTT4D
	 sky++GWqFAZPmeY/zj97JP5RTuGLQju2SgG54aFPBSiguk0eV/GWINX8V7dv6MM0n9in0
	 L2JdEc1/DSS5L5s8f48o45w0RBn/swDubL1qNTRwI+ZpmKZq4k8kdzM4xYkGAb/HY5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbsTiPck;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114A1606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbsTiPck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D841F000DB;
	Fri, 18 Dec 2026 15:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608066;
	bh=SEi2D20ZZiNbvtWkReFs0IO+PMclyDWlAXY+MtiLt+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GbsTiPckn1s2iq8o0efUXunK/lgJDnQvL2mnfxD3eVkmYFxGrDQAk9XCw8dRCDl1q
	 pqinzAwuEsKVDq6CoIYd4pj5w0jLXYs/8Z4vJtUrqksNhrfm6CV5ePGirgw0+0FmZA
	 uegXB8Q1bzd+ZldR+7XfN0jUrBvEYfEy9UTJtn4ymMHacVC073b4mnb/AuiSSFi14V
	 xm3KeHNIZGXCOfefw49ySLqfLkq0k61HCRERKH1tzBq0PYb+8T5zfGprK1ONE1/HWm
	 kmFXtim5h1ltPjQMaawQUMUxzsdsXd8MWmW4I4OLNXy1/3z9pNCfn39U9vYaQDYD7F
	 IMRYnlMebzL0w==
Message-ID: <sashiko-outbox-278043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/20] hwmon: (isl28022) Reference of device table in
 driver struct
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <7b2395dc225c4c37bf8c268560322b404299e5be.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
 <7b2395dc225c4c37bf8c268560322b404299e5be.1797606280.git.u.kleine-koenig@baylibre.com>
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
Date: Fri, 18 Dec 2026 15:34:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: (isl28022) missing Fixes trailer for commit 39671a14df4f
--

commit b942b2d48250d79eabd820f4ff44116ae7951824
Author: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

> hwmon: (isl28022) Reference of device table in driver struct
>
> If a driver is loaded due to a given device's compatible, the driver
> should also match that device. So link the of_device_id table in the
> driver's driver struct.
>
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

[Severity: Low]
This fixes an omission from when isl28022_of_match was first added
without setting .of_match_table on isl28022_driver.  Should this
include:

  Fixes: 39671a14df4f ("hwmon: (isl28022) new driver for ISL28022 power mon=
itor")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797606280.gi=
t.u.kleine-koenig@baylibre.com?part=3D4
