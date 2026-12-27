Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385278;
	b=1Pu9cLITUCCcFWtsSOy3s/R1DIkbBR3eSlbTBX8PsLQlVddmhmw1c3wF3JlA4vY38k0D
	 pGS8zl160zw6gV55ApcAN3HBz7JpGD94D3625r3XSW5MU163lU4pWdaqqw/uSBanlyGFq
	 tDGB+JYt0aD8+E8l6WoqBaCdeMVPLEC2R8gvC+9tIiZLMHWh6z+yz3DAiLS25qvheECxJ
	 G4mvXA3tSMDC3bHzgdAAGWt7hprELkDcHuzuxa5/1L3T4cvBHhbkCPYvqXuPAZPOWzOcB
	 QDihJbmZPs+1I+sh3kx6XY1+X1maufTc3KU85GXfzF1gaAQUZVb2uiSqXil2twK3sjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aP2Pm5WAJMoCKug4Ov789iJY72Eicw0vF+Uj3mugoQc=;
	b=aX0+l1DMJAYACB4EZpm1moeZdTzb9tsOIFvq/QYZ/77iizhle4lv1b+e9JYu5hE48vgf
	 aj2koHuc1T21Rc/Np1jGQg9oXeFVHH3Vz0CBVBOE4Sx8SEkC+m+mqagx+ygmd4PgjDD4r
	 JeBhQYd81rI80jp3/SnugxbBrpOhUMB4i3lFXw0OTK99Yjm6Tahgb/roZ+PtRJ92xQh9w
	 c65Z/eZ3My06LcCoDx7XFItZVjNmsChFC8uEAFATqZUfnSMffcp4eLRnV9cDQcWIx5Lkj
	 5bhVxNJyvtb70/D62sJn8OpakFnPm4xx+PWrdcRqHekacIi064hbIyS3+NPeBU1q53Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erLwIEy7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4747A606A31A
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 15:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erLwIEy7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65ED1F000DA;
	Sun, 27 Dec 2026 15:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385277;
	bh=aP2Pm5WAJMoCKug4Ov789iJY72Eicw0vF+Uj3mugoQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=erLwIEy7oerRANyeJco0SzSHbDXRexDd4Iv9jFaZn8cPrThKjA8TBuzMSbBWhZXjT
	 W9dmgAv36XjI1bjiO0JBy/Pv9KMM6OCLG9KTrSn/k27VxFkAiBjqZumD8Ow4daOEcN
	 vHEiD1EyHXrJZtdj/+Sj0Qssmz+Tai0jm7oGUVLsIQfWRRk4Pisw602DEYrlGCzY0i
	 JX8hjqNpHqD8rN0cKe03JmIUSEPeMG0HWjWn/15C2eqo66VL6zjlEw2Zjvy8SAOGmu
	 c4/qt0ES04Uv7gv/+X9f2ds/FVTDZ3cNd+E+LI0on2vZSth4g1n1gi2XhrAsJ24q1M
	 bnBCceXBB4bdQ==
Message-ID: <sashiko-outbox-289640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] platform/lenovo: wmi-other: Add IDEA4003 to battery
 hook deconfliction list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Favrholdt" <linux@how.dk>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-3-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
 <20261227-lenovo-arm64-83sr-v1-3-8e873b6646fc@how.dk>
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
Date: Sun, 27 Dec 2026 15:27:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/lenovo: wmi-other: IDEA4003 deconfliction compiled
  out on arm64
--

commit 2a845f3a439474664377fcca1c51334582dc9e3e
Author: Peter Favrholdt <linux@how.dk>

platform/lenovo: wmi-other: Add IDEA4003 to battery hook deconfliction list

This commit adds the IDEA4003 ACPI HID alongside VPC2004 in
lwmi_psy_deconflict_list[] so lenovo-wmi-other yields battery hook
registration to ideapad-laptop on arm64 Lenovo laptops.

> diff --git a/drivers/platform/lenovo/wmi-other.c b/drivers/platform/lenov=
o/wmi-other.c
> index a1ed4885bf23e..498be0a103b39 100644
> --- a/drivers/platform/lenovo/wmi-other.c
> +++ b/drivers/platform/lenovo/wmi-other.c
> @@ -970,7 +970,7 @@ struct lwmi_psy_deconflict {
>  static const struct lwmi_psy_deconflict lwmi_psy_deconflict_list[] =3D {
>  #if IS_ENABLED(CONFIG_IDEAPAD_LAPTOP)
>  	{
> -		.hids =3D LWMI_PSY_DECONFLICT_STRS("VPC2004"),
> +		.hids =3D LWMI_PSY_DECONFLICT_STRS("VPC2004", "IDEA4003"),
>  		.methods =3D LWMI_PSY_DECONFLICT_STRS("GBMD", "SBMC"),
>  	},
>  #endif /* IS_ENABLED(CONFIG_IDEAPAD_LAPTOP) */

[Severity: Medium]
Is this IDEA4003 entry ever compiled in on arm64?

In drivers/platform/lenovo/Kconfig, IDEAPAD_LAPTOP still depends on
SERIO_I8042, which depends on ARCH_MIGHT_HAVE_PC_SERIO and is never
selected on arm64.  CONFIG_IDEAPAD_LAPTOP can therefore never be enabled on
arm64, leaving lwmi_psy_deconflict_list[] empty in lwmi_om_psy_ext_init().

Since ideapad-laptop.c does not call any i8042 API functions, dropping the
stale SERIO_I8042 dependency from IDEAPAD_LAPTOP would allow both
ideapad-laptop and this IDEA4003 deconfliction entry to be enabled on arm64.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lenovo-arm=
64-83sr-v1-1-8e873b6646fc@how.dk?part=3D3
