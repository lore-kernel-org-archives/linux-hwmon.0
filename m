Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892826;
	b=R6tvFew/N6DFeg2gaD4YgoHSddON2cUEP/6urgIpajh//7eXkUUSIfcDt+qF1tvH2Quj
	 aHTqWsM/3cdyh0np5qZUhzAX9pvu2HUwm/QlCDO8Tnnl9yHCNSZdl7yhiPMF2mzDhuX1M
	 cNa3vhCA+MMCelWo7guzJDXnB0exO9qkKBkUJS1jj7gXXByONi23S8su4y4yfHw2H2VPQ
	 gI9M/QTjg4Vf2vfJLYtLlrDI57uH8tiIHLJy+zKW94x9dWHPrAPU3WlpPirP38cnLRyFk
	 1ptB/4jqyxm21U3udOYjul/27iWTcsunmRitcBw0lpnqau4v4pOsKFKXrXfnvN9TtaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MLCbYbtj8yCLdlENJvOMgF5vLnyLbFQokgAtPx3bw70=;
	b=HbZ2beNkt4bXo+VvXLlHKY1nJ0fbWoyBVikWY8YhvxqzZWF/sT5AkbCHVPghkvZVacav
	 /Blb2/d7ZZiav9cZnaVfpqqdqVjI0H/PFmUOSME6GNiylM5iSdQ8IPTA0Aoh+4wX3CWEz
	 n2hlKNUWIk59Obqb+LwEym24yRC9rpmlnQnqr3SnPEWLs2Jvk8JEgYo/gX5feVwQWMx8C
	 cr5DcxtoXntz7n93buTgnrs6DzXZBJaXs8CfBbBJ43jgw/iOnDnmPvgbDK+YLbbNjVfGD
	 oatDQGkOQptYvatjlpd+R/tWpXozxHqeGFW/DZKNADddFwiLTuTSWhdTx4eKY8Tdodg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEsvPC53;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520BF606A336
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 22:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEsvPC53
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EBAB1F000D9;
	Mon, 21 Dec 2026 22:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892826;
	bh=MLCbYbtj8yCLdlENJvOMgF5vLnyLbFQokgAtPx3bw70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hEsvPC53bDUoAc2WAejvRHhvq4gzEM/YppNekFZ8sNdZZbvF4w/rvVTyNWdMTsKx9
	 g1EmuWblYQQ3uSGF9in0JtiBgCKzVAVUZoPpRuzBYX0AxUxEmLtyopvnZx2cKmzCRi
	 TaEtlLkz6CFk+7uHUDYmSaVdWT98a7c07joes5KjQHOYuvNHm7WpMxdJU5Gh+ouMx6
	 hWnW4K2QM2F8leVeAUUo3ziYUjcvnEbv1Xkjas78uZCYrJH3xV+ElRMjoITSzZ9sip
	 wp+cR80kgnePetfyGbQf0iH+Hl5ivmZaPmkJerv1LpBcxTlaix/0izvSQd8IMdlD4l
	 GSHxGEHnTxH/A==
Message-ID: <sashiko-outbox-283427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] hwmon: (it87) Restore limits and settings after
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221221542.12374-10-brian@bmak.me>
References: <20261221221542.12374-1-brian@bmak.me>
 <20261221221542.12374-10-brian@bmak.me>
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
Date: Mon, 21 Dec 2026 22:40:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: it87_suspend() ignores ERR_PTR return from
  it87_update_device()
--

commit 5a8cb4b6e797570b2d20a6966756eddf670569fe
Author: Brian Mak <brian@bmak.me>

hwmon: (it87) Restore limits and settings after resume

This commit refreshes cached register values before suspend and writes the
voltage, fan, and temperature limits, temperature offsets, fan clock divide=
rs,
and beep settings back to the chip on resume.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index 972ddebccbe1f..c1e3202317e79 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c

[ ... ]

> +static int it87_suspend(struct device *dev)
> +{
> +	/* Update the settings to restore on resume, see it87_resume() */
> +	it87_update_device(dev);
> +
> +	return 0;
> +}

[Severity: Medium]
Should it87_suspend() check the ERR_PTR return from it87_update_device()?

it87_update_device() returns ERR_PTR(-EBUSY) if it87_start_access() fails to
acquire the ACPI global lock or Super-I/O access, leaving cached values
unrefreshed and data->valid unchanged.

When data->valid is false (for example after set_temp() writes a temperature
offset), it87_resume() silently skips it87_restore_settings(), leaving user
limits and settings lost at their post-reset defaults.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221221542.1237=
4-1-brian@bmak.me?part=3D9
