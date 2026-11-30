Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008204;
	b=Tg7hPy6GTBh3mjCHU37JVfL8spSqVpYeE5/T0iV+VsvzCPLpzD7P4FVZlCdXwJ7FWyxK
	 by7K2Tgl78baoCZOqGCzyEJtGXzcDSgxx46AXN0YUYa68WW5Z3ytyKtQpDuVjS7qXtbRR
	 5SLWZ1PNtukVkihs2KYrpRvMKb20f+y4nIotU7084h/sCJYX3LjNJ2SfyDYh6KVztxGH4
	 XGfioLGpRmJ9lMZ3NuxwYbFdTk3EniesZfQuERMsq3BkuBolc+QfV7b4DGqPOFI+FwWnl
	 YCF3qc2SKCjPOb8535MX7tFzUkpTk9TOg/n4WUYfqDolDYRhkUTSMsbes2c8QDhmz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3r6dHRUG+/gdBsRq9YsgNpIGSSgmxczK897vPfrHkmY=;
	b=YJBvHflSKnBtocp+o853kjIJ/U9W11+pw7yBocPk85KgY6CEn2Sy1bqwKwwxqJ4EoMQe
	 u1+cDGS0UbVmy73MqSUyWiA/+lbQ5hMO6rihM8XVKWtFhfEox/2GZGCUijDdXPxl0L57k
	 +UMOsj352Mcj68BoUIH/o2CRHKfqxFlKEariPMXE3th6viMxK2mayrRis5jF3NaOnFRg9
	 IQV0RzCOCkOpg2/MuQNYh85BQ83iQ+HOjaexFuE4mADPbOPEZEfzdxK7Pn4uWx/d3p3+C
	 CxFcczUD1VSwrAGJjKpkZLw6rFvX7BnVHDepJUUqgsE3XsiNNJwGzh3awlzCYn76Z6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaoZ++r7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D52606A683;
	Mon, 30 Nov 2026 03:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaoZ++r7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8901F00896;
	Mon, 30 Nov 2026 03:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796008204;
	bh=3r6dHRUG+/gdBsRq9YsgNpIGSSgmxczK897vPfrHkmY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LaoZ++r7zdnmV13lY2KwyC5NO96HQeZGx/idHYz6Av/SkP62LGEOCIyqTFXPO+KR5
	 gkR8wJ8zkdGiaXgczP6f6X288hsvqSlg0e4LDQZqoFhWPZ8dWVEsEkB3CFE+NO/7d0
	 oIXJHnpVs0eC5Vo5glwGC13RnQbZfSw8RWf1+E60HTTjuZmvaDIpqdNXcNYAUDV2P9
	 /sGBZypm+/jk1Vnxvii17fMqi8cf98YJbosrcyjLSTEJudfw/Fsv/VvxdOgXYVwvmI
	 ol2zYO1dglG1jg/5zRsZ8KNoHEBexfiY5TE088gMALGO7oULGRbjFqc9cCPfDSye0I
	 KDWJROMrGcMxw==
Message-ID: <sashiko-outbox-240292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] hwmon: (pmbus/rtq2886b) Add driver for Richtek
 RTQ2886B
Reply-To: sashiko-reviews@lists.linux.dev
To: cy_huang@richtek.com
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <a38945fe8ff955a9585b273f2a5a8f0b52c001d0.1796005535.git.cy_huang@richtek.com>
References: <cover.1796005535.git.cy_huang@richtek.com>
 <a38945fe8ff955a9585b273f2a5a8f0b52c001d0.1796005535.git.cy_huang@richtek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 03:10:04 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: (pmbus/rtq2886b) positional initializer in rtq2886b_id
--

commit 1a2a3df8ec61adbcea8332031ede52104c13b6a1
Author: ChiYuan Huang <cy_huang@richtek.com>

hwmon: (pmbus/rtq2886b) Add driver for Richtek RTQ2886B

This commit adds a PMBus hwmon driver for the Richtek RTQ2886B
synchronous buck regulator and its compatible derivatives (RTQ2880B and
RTQ2882B).

> diff --git a/drivers/hwmon/pmbus/rtq2886b.c b/drivers/hwmon/pmbus/rtq2886=
b.c
> new file mode 100644
> index 0000000000000..f197cbac4d976
> --- /dev/null
> +++ b/drivers/hwmon/pmbus/rtq2886b.c
> @@ -0,0 +1,117 @@

[ ... ]

> +static const struct i2c_device_id rtq2886b_id[] =3D {
> +	{ "rtq2886b" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, rtq2886b_id);

[Severity: Low]
This isn't a bug, but new struct i2c_device_id entries should use named
initializers (such as { .name =3D "rtq2886b" }).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6420e55349f8dfbc5d7=
2408ec07bc58286fe3f10.1796005535.git.cy_huang@richtek.com?part=3D2
