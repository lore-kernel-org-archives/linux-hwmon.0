Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209936;
	b=bRST/5BVm97ba7DaxI0f5jqpzDmtOfikuYq+OTD2fww2ORKVqMO1tR6ZFBtzIpeuXpaQ
	 9suCMAiXRDUCMVhPYieXqzCGHIFkU8M1g1Wztwp5XQwWO6wjHOEa7EpfSloj/OBD/Mt8L
	 uWyoj15yppfwwuQHoXy4lLdXernfcHs+MwXLOn1rr7ca2JqOwQOkSTCqDO+2Lx//HBevO
	 fIZYpM2shB9OY4wrmWKxVpJxkc0kXQGpLE3V9ZitMhZnzdqhDmOk29ixM5gCwUwovka1O
	 +EIthrJ7YJQvecduyjvqLtt61mAt6JEMV6cxB9mo/lleXgK3OgrlNhXRO1zN8wQnMcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SjV0GQliSK2DF0euwudTqMz7P5nZ4B6HB57sPMsOIrs=;
	b=Dk7XGPKpFhxm+2bIaxETxvayM+2H+y1GiLv91qO3mWfP3etZNwvU/ZFb5M8K8xNeVEJN
	 3wOz7OtKrVtoKRMA6aZMT9vO3ozJaOQtQe4dDauUOT4kmYPPfTLc2EOd1ltCTeOvD7+ow
	 uXl0vb6nEbcwi9s00DSTbAHFOFuwIIM9v0zEicFDZGvaevuV1ninvJ1e6hS2DMtUhAld8
	 jczLC1xDcA3ykwqRX7kumjGooL2J3uSELQ2axZpVAFyMmMjLVEy+iFYAiZpW3UcKTj9Yg
	 NYK8LoZb0Ujqj2CpJ6wtyW/krbo0H5qkWAG94+f9hSyEuDNLYtP4n6kMzRLn3k5LqDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgUp4fQC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7F5606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 00:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgUp4fQC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E691F00936;
	Mon, 14 Dec 2026 00:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209936;
	bh=SjV0GQliSK2DF0euwudTqMz7P5nZ4B6HB57sPMsOIrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HgUp4fQCX9Hcxdx+DIrBu9iCS4LzkZ/AHhqXloYzlxoUajGkEt8hN+Jf1Uj2pZmNx
	 IA4pXOhBP/yuMPvy0cZuhOkmXzkdWZRMN9ZRlD26X+tu4qjdwFbE1wDwQv91ji9FoR
	 hY/F/QF6+pCKmrX4lTWylyZ4Ou0lyhjCcdp4busGcf3+suZYJkR8kzKkOVMM3RAP2r
	 Y1M8cPyTEAIrrbSeAwitiP9LtAq44tGSsu4SmGL7eTfHtnGJPfRKsj9R7H6xTsY6G0
	 SKNUj6iGeLHVa9UQIswRFirxG2NXX9qneBvqQt4tjLfMNlROwB2KCR0EM2eq++Az2h
	 YqYhSHja32CPg==
Message-ID: <sashiko-outbox-267550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] hwmon: jc42: use pm_sleep_ptr() and
 DEFINE_SIMPLE_DEV_PM_OPS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB2528772F0CC56E989C656A4CA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
 <SN1PR12MB2528772F0CC56E989C656A4CA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Mon, 14 Dec 2026 00:58:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: jc42: undisclosed hibernation callbacks via
  DEFINE_SIMPLE_DEV_PM_OPS
--

commit da82f5941693be8e71fd8d2e8d273edd590a3744
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

hwmon: jc42: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS

This commit replaces the #ifdef CONFIG_PM guard and manual dev_pm_ops
definition in the jc42 driver with DEFINE_SIMPLE_DEV_PM_OPS() and
pm_sleep_ptr().

> diff --git a/drivers/hwmon/jc42.c b/drivers/hwmon/jc42.c
> index 3a0308a5c656f..f57e42386d502 100644
> --- a/drivers/hwmon/jc42.c
> +++ b/drivers/hwmon/jc42.c

[ ... ]

> @@ -567,15 +565,7 @@ static int jc42_resume(struct device *dev)
>  	return regcache_sync(data->regmap);
>  }
> =20
> -static const struct dev_pm_ops jc42_dev_pm_ops =3D {
> -	.suspend =3D jc42_suspend,
> -	.resume =3D jc42_resume,
> -};
> -
> -#define JC42_DEV_PM_OPS (&jc42_dev_pm_ops)
> -#else
> -#define JC42_DEV_PM_OPS NULL
> -#endif /* CONFIG_PM */
> +static DEFINE_SIMPLE_DEV_PM_OPS(jc42_dev_pm_ops, jc42_suspend, jc42_resu=
me);

[Severity: Low]
Should the commit message mention that DEFINE_SIMPLE_DEV_PM_OPS() also
enables the hibernation callbacks?

Previously jc42_dev_pm_ops only set .suspend and .resume, leaving
hibernation as a no-op.  DEFINE_SIMPLE_DEV_PM_OPS() also wires .freeze,
.poweroff, .thaw, and .restore, so hibernation will now shut down the
sensor and run regcache_sync() on thaw and restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB2528AE7ADF=
2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D2
