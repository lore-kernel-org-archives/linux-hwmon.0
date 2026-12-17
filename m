Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520694;
	b=kpGuTpJ8g3zG5vv1dStEJM48/apmjcd+OrKa7di00RapNrBo5l2DhyIBqqDE9OH/uekv
	 aCY0+XBPOR8IpSzJ/v8RllAYg66FgUnizrAJOJzvHKUyGA5JmUF6KdG482iRyMRl4ATDn
	 lDTOLxIdsX0ybT4gxpKXWcssBRwjB3lUfFUvhhZSzGHp+Kxze/IcGS0QR1L4PQEumqvRM
	 mPxmhJrYqOljEb75bNI6xZS8Gv8ekRQx/5syCAwmgvAuvSkalpEiqI4/be6tXONJvk88T
	 oMWWp+1UV+HQk7D/u0MS7miRW+tmfz0Ql6xKmwBgWlvi+DFftqoAxdvdXYWh+p8PNcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GyGx/QVwIBTSFgcarBi70ijv7h3J/tT/Y3Hf3BSQFe4=;
	b=RlZuY1Q5OzuxHxTR3wYI/Db4BDbQtrKAQEPnOarRqsJlczuNQ5OZtOQp5FH9wk6M52jl
	 IgAHtmgOn5ddhLwTzM9SvVmnwxB+8v553FwLY0HFtFOMcn5KVgJMge2IuIJ9mIhiQCUSV
	 lKQYEOL5sq5NPyKvnU6j2SPnNBpE3VWbU2SfDthnENRAljWHB5dTKFpaNueNznFlegytS
	 2ZB+eV0aMqM89W6YEvhoeNvsZbMDWKY4nYAav05rYbn3qh2+nwmJ/7Ws6Wz9LMeNezRrx
	 n1wlv5lbwvBPnI+5DxbrWBzqN9h186vU9z7wIvdVE4dLc0Kl14kY0v8w2tVtQ9LGA9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqSm+z2v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACEF606A32E;
	Thu, 17 Dec 2026 15:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqSm+z2v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B8DF1F000D9;
	Thu, 17 Dec 2026 15:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520693;
	bh=GyGx/QVwIBTSFgcarBi70ijv7h3J/tT/Y3Hf3BSQFe4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EqSm+z2vyg3t3YYjTDM4u0L5RpHduN2l2r0Qc3UP4NJWs3rdjCw410IfLqB9jSa+Y
	 YgFxKT9z+phLjSGC3/kw71rOGS0QD/Y2VeZC8CWfw7lTLMpTCD3cuIBUkIOX1h2AZN
	 timzZ7aOqJU6ywdDr1DjsDfJNoCRvrya8e1+9nu/dvAAvKKdbt/c/GyOjI6RIE53Dz
	 1WpjPLCBtyJ+MdkBiZarrvzoykhO6A7UIb42SEKc2xDMNr5NHtGyFX48uMaiUjNC1k
	 PriddiImnMl9rJBkRMVkIBzIcVvps5/sMbn46ZHNpSLGnhjY5xbIVWkwepw1wU4kE8
	 gr7NIiGaEPOpw==
Message-ID: <sashiko-outbox-275544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] hwmon: (ds1621) check I2C access errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-ds1621-v1-v3-3-f56f685d27f4@qq.com>
References: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
 <20261217-ds1621-v1-v3-3-f56f685d27f4@qq.com>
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
Date: Thu, 17 Dec 2026 15:18:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: (ds1621) commit message inaccurately claims temp_store()
  locking fix
--

commit c483ba458ee731ca08f155223d0d38a4479acce5
Author: Miao Tianzhong <3514767322@qq.com>

hwmon: (ds1621) check I2C access errors

This commit checks I2C SMBus access return values in the ds1621 driver and
propagates errors to callers, updating cached values only after successful
writes.

> The resolution is now read while holding the update lock in temp_store()
> to avoid a race with update_interval_store().

[Severity: Low]
Is this paragraph accurate?  temp_store() already held data->update_lock
when reading data->zbits in DS1621_TEMP_TO_REG(), and this patch keeps the
same lock scope while staging the register value in a local variable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-ds1621-v1-=
v3-0-f56f685d27f4@qq.com?part=3D3
