Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385425;
	b=jFDW3MV+BbTY7TGywvwWRnh6cCvhofkZvjGH1ccDDGMU9rEjukbmgMtKdlNqOELAyRac
	 k9u9segPjeDjv6CiXLsaqfU0mHajYcaKOUR//T0z/EH0BIIRApGoBM1Ul/n/kr4tbpyMt
	 ZLX1rl9kq4nwoZ73UzDf5gMnFAs0q6tMQLsubudE2HG1gd7GxE1Ylj90VrDJOR1mTjoKT
	 mBd3bYyY87xrrEgG+k7mWP2jSQo//e1PTGJCcYcpMVCEfHhFRx8JJmLEh5OKMhTrEzMxL
	 FWZafvu+7slDmiL9tZfU4WAVxXLjJ6iRM2bt9rFFKxy2orguEjs79K+4/mv5i5VvZmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oJVnVTPdughuSOwMm+YIcts5L0BghT+QWfIAy8QhvwA=;
	b=PBfMHYR05L/IiwmGD09+Vmd3DhU+qEuFSVcUN/Rt1Phwl2utrfaAKhoQvuhQLBIGiMkr
	 yM1bHvowdgdYADjK3MkrZqjl+dcrXcQammh5F03zgOogQgGzX03qLx43ixKDiBXvLslPP
	 KADCaICj7JRS1TTal04/I6loe9stuF+PLFfOuDzgWoM/BU/KYz3QpsBPIeDXaQ6poKvmM
	 yKMby7GD55sybWJC07WA7pU/zW+nmHWpK61amKCKl4NjWpZsvT/pSuz+alycsDyVJuABv
	 ndpXxsC9C/Wsg1Lo0IuHNjryH1FdXJaTIDOmW7AQrtvKhrs7xPvs9P0wOealvwgsb3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4dIiT3f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451C2606A31A
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 15:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4dIiT3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9571F000D9;
	Sun, 27 Dec 2026 15:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385424;
	bh=oJVnVTPdughuSOwMm+YIcts5L0BghT+QWfIAy8QhvwA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M4dIiT3fK1AHljdieqr0A7MwgsGmhXLO/Rp4RRM3ky3Vu+VuS9L2eW8fU6C7Bf1s0
	 tBkuX/oueno82JhpN8/T3LeULUCYENahBOThalVt3MYiaG8+VsI+elsoEWO1/MADBH
	 waiOvlc/fvEi1XX7DCC3r7c/RnN1vLPjOkZSNRvb+QIP8tYGNzcgEEis2NEfwCsCqj
	 T0Dn/TKLmFScbgO7lyIm4aEdzAjK+/rIw+TY8PdsDr78n+IqUU5+95oWLNRv+JZHjZ
	 XPjettTbkBNV2JdeyShGJGU9FbB8jZxffl08u5zh8n+wif2QbEVxLpfUA8Rx3/wSyj
	 Q2/RzQtw9IKsQ==
Message-ID: <sashiko-outbox-289645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] platform/lenovo: wmi-gamezone: Probe thermal mode
 when SmartFan version query returns 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Favrholdt" <linux@how.dk>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-5-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
 <20261227-lenovo-arm64-83sr-v1-5-8e873b6646fc@how.dk>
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
Date: Sun, 27 Dec 2026 15:30:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] platform/lenovo: unscoped fallback in
  lwmi_gz_platform_profile_probe()
- [Low] platform/lenovo: negative version accepted in
  lwmi_gz_platform_profile_probe()
--

commit 6541688ec71a7c4e4533666f35ec8ecec9b5617b
Author: Peter Favrholdt <linux@how.dk>

platform/lenovo: wmi-gamezone: Probe thermal mode when SmartFan version que=
ry returns 0

This commit adds a fallback in lwmi_gz_platform_profile_probe() to query
lwmi_gz_thermal_mode_get() when SMARTFAN_SUP returns a version less than 1,
registering the low-power, balanced, and performance profiles if a valid
thermal mode is returned.

> diff --git a/drivers/platform/lenovo/wmi-gamezone.c b/drivers/platform/le=
novo/wmi-gamezone.c
> index 94a57b0160cb1..cb6d2ac053c0b 100644
> --- a/drivers/platform/lenovo/wmi-gamezone.c
> +++ b/drivers/platform/lenovo/wmi-gamezone.c
> @@ -331,13 +331,21 @@ static int lwmi_gz_platform_profile_probe(void *drv=
data, unsigned long *choices)
>  	if (ret)
>  		return ret;
> =20
> -	if (profile_support_ver < 1)
> -		return -ENODEV;
> +	if (profile_support_ver < 1) {

[Severity: Low]
Should negative values of profile_support_ver still fail immediately with
-ENODEV instead of entering the fallback?

lwmi_gz_thermal_mode_supported() fills the signed int profile_support_ver
from a 32-bit WMI integer, so an ACPI error like 0xFFFFFFFF (-1) enters
this path.  Restricting the fallback to profile_support_ver =3D=3D 0 would
reject negative values immediately.

> +		enum thermal_mode mode;
> +
> +		ret =3D lwmi_gz_thermal_mode_get(priv->wdev, &mode);
> +		if (ret || (mode !=3D LWMI_GZ_THERMAL_MODE_QUIET &&
> +			    mode !=3D LWMI_GZ_THERMAL_MODE_BALANCED &&
> +			    mode !=3D LWMI_GZ_THERMAL_MODE_PERFORMANCE))
> +			return -ENODEV;
> +	}

[Severity: Medium]
Can applying this fallback globally register a non-functional
platform-profile handler on Lenovo models without GameZone SmartFan?

SMARTFAN_SUP returning 0 normally disables this driver on models that
rely on ideapad-laptop DYTC.  Probing only lwmi_gz_thermal_mode_get()
does not verify that SMARTFAN_SET works, and lwmi_gz_profile_set()
passes NULL for retval, so a stubbed SET method silently succeeds.

If SMARTFAN_GET returns 1 (LWMI_GZ_THERMAL_MODE_QUIET) or mirrors an EC
register while SMARTFAN_SET is a no-op, the handler can disagree with
ideapad-laptop.  _aggregate_profiles() then forces PLATFORM_PROFILE_CUSTOM,
causing platform_profile_cycle() to fail with -EINVAL.

Scoping this fallback to known affected models via the existing
fwbug_list DMI quirk table would avoid regressions on other hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lenovo-arm=
64-83sr-v1-1-8e873b6646fc@how.dk?part=3D5
