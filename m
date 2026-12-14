Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209834;
	b=aGTtPykfLeI0mlK8nMydq/SA6mJVb5axAuyqtc4aGyXaQZ8dBrVYZiEqkQEUh6hidAFv
	 2S8CgzbdJodJX4EurA+Du9tmW+cW2R3UdK6pc9xY4yflUXk95pH61GpijbsHhgykIS6W0
	 z5pzOTYvx3/d1FHppXkSPdjdpjSx9rIlruFWoMnW2Elzfv1rjUQv1VNQSULdZXwSxQM1p
	 Qtd/yeDvhAO1Hvah3y+M24joY5KlJfpLYExYDQiSMtj0N2uz0wiLNjKzLToKRSZD36rDT
	 /CH5+NaE5ybCc3QDdZIxUCkuNnOzP+SNwGKK0E6A3BfTspSkvLxCqMdzaDFiYelzdgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tT2HLVsKYB1ulR+/Y4zQ7rd1jOUgIP8yXdbGbj+Q1sw=;
	b=DBLut9MMcXnCNE+DtmLrl7gqdUVJE54HBUZ0PbZ/aUB91JJyZGQmgwSNh0/rESaLIPMD
	 h7PCM6TESxKS41D8JFy6Hyk3p/CQA4qt3tMqMlJPpq2P5HAAJDuyiynf6Vg2CoR0AkR2j
	 qmhwuo1pfFH3a00Bi6SjojuryExaGQ9fYZd4QJWBP5nw4yUGQZT9x02nr2PbKeTylwUUV
	 590+HLAJZCGbpnra1XfpVUVWikU6yhYgGH/e5UacsdaZXrH4gAO6Tbq2UGK9Eb15QMiY2
	 4wooVztc+S61355dBxUasr05MRtWggZQR8j0CwagEyqhn14TrqTbfFr2Y8FHy3dWkYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSUEKLPR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190D5606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 00:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSUEKLPR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 967171F00936;
	Mon, 14 Dec 2026 00:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209833;
	bh=tT2HLVsKYB1ulR+/Y4zQ7rd1jOUgIP8yXdbGbj+Q1sw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OSUEKLPR6sYaw0PLssfDVHm6utadkMb2wO1x9PvyMTLXpF/ECsmi0rjYAEif04g/G
	 o37qkVenPKRVXKCFFfifuBZnT0QYXBPUabrQwZ11ZqA/unZeHTV1UwgHdab+F0AC05
	 W/kW/UJNlHgruAeQXZ4aVZQwLljN/LvT/BCbSLOkHOqExQxACfcih8Lsa+wofTnyS/
	 6OMt2bRQ4AmRST4kZWjQK2Sff8JdYUdd9pZJccOLYooSSN/7g1qkmE5ZIQfMZYiAD2
	 F4PvuJ0AXVtAe6OuiEIBC+0/P044fzrKZ4GdqDGP4yBVBauO4mKq7tft2pHn3CrC5x
	 eCRQvpXzLGr9g==
Message-ID: <sashiko-outbox-267546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] hwmon: w83627hf: use pm_sleep_ptr() and
 DEFINE_SIMPLE_DEV_PM_OPS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB25286C520A760BDBE2C991C8A5502@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
 <SN1PR12MB25286C520A760BDBE2C991C8A5502@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Mon, 14 Dec 2026 00:57:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: w83627hf: undisclosed hibernation ops from
  DEFINE_SIMPLE_DEV_PM_OPS
--

commit cdc6102fcc51e0b083eee2d6bb529b475b4b1cd4
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

hwmon: w83627hf: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS

This commit drops the CONFIG_PM #ifdefs in the w83627hf driver and
converts its PM ops to DEFINE_SIMPLE_DEV_PM_OPS() with pm_sleep_ptr().

> diff --git a/drivers/hwmon/w83627hf.c b/drivers/hwmon/w83627hf.c
> index a26f4cdfb8e2e..b880a6e75a6a1 100644
> --- a/drivers/hwmon/w83627hf.c
> +++ b/drivers/hwmon/w83627hf.c

[ ... ]

> @@ -624,15 +621,7 @@ static int w83627hf_resume(struct device *dev)
>  	return 0;
>  }
> =20
> -static const struct dev_pm_ops w83627hf_dev_pm_ops =3D {
> -	.suspend =3D w83627hf_suspend,
> -	.resume =3D w83627hf_resume,
> -};
> -
> -#define W83627HF_DEV_PM_OPS	(&w83627hf_dev_pm_ops)
> -#else
> -#define W83627HF_DEV_PM_OPS	NULL
> -#endif /* CONFIG_PM */
> +static DEFINE_SIMPLE_DEV_PM_OPS(w83627hf_dev_pm_ops, w83627hf_suspend, w=
83627hf_resume);
> =20
>  static int w83627thf_read_gpio5(struct platform_device *pdev)
>  {

[Severity: Low]
Is enabling the hibernation callbacks here intentional?

Before this patch, w83627hf_dev_pm_ops only set .suspend and .resume
under CONFIG_PM.  DEFINE_SIMPLE_DEV_PM_OPS() also populates .freeze,
.thaw, .poweroff, and .restore, and pm_sleep_ptr() changes the gating
from CONFIG_PM to CONFIG_PM_SLEEP.

The commit message presents this strictly as an #ifdef cleanup for
CONFIG_PM=3Dn.  If wiring up hibernation support is intended, the commit
message should mention it; otherwise only .suspend and .resume should
remain populated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB2528AE7ADF=
2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D6
