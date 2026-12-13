Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186533;
	b=DOAGwygTbjwxWYhCa4KBa8/mmhDC4kjBq1aUyWURngdCb9JDfLJodcQDBKLk2Him0A+E
	 4412NpTBnIvsXrP1ETKBW1+W32h5HmovLMVfFOamWiztWIIhZJFS6YfcYG7my5URK04zY
	 G/AZfL4NpSV4Z4zmLxcWRiSKMpFed6atNl1Iqtbro+5OL2+eZsTYyFDz1ehz5G9PIYT9p
	 sH+X39glNQXKy/SJXIR3EHmhcy60Tddh7nMoTxBrosPBwVF5ABvTrF95IzfDOJYTncfTJ
	 1OxyzoBAp4E9x8prMZBM90hZwd+hWFGgTmNhw56o47LkoqkoJmyZVoUp1/oDASpQSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3uHhhXpHs03AYcrH75n5bVW5LcFgbSMiRMkT8q9KB04=;
	b=bJgQrdOoFs/hKVfoXHRDcO1m55ZqzRUIp4jmWInD9XWFfRrxjvPxpqZAbDLrPlr93r37
	 mg9OjxQ7pvfOkQx6d8YkXKu5hwKFajzcff88AuLW4EnGEtGFH5/5tSxpuJy2UgY12g5Y7
	 4C4QcOC8iwKvdkgKZGBV1K6/wcDHL//VlH/ydffabgaFdSZuAqH0jqEftPMx0zobXBMGZ
	 VGq75MUnkcWPp4sXgo9x58DygHxZxnlXvx4HPW2QLNIQiIDN2HhK9ymSHqcRJd8kjCKmZ
	 nocaXvnOjpeLp/m2UBXGiUyCVcn4MBpT/YFwAwDbCUI5sOoEzBfDZnkK884EYx3tx9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSBQ6BBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B291606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 18:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSBQ6BBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A0E1F00936;
	Sun, 13 Dec 2026 18:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797186532;
	bh=3uHhhXpHs03AYcrH75n5bVW5LcFgbSMiRMkT8q9KB04=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OSBQ6BBZDDhUmFkBtGWNSYgGtMD+zoCCK7LoyPfseEZMXzFAnpv/L0k/rLNHsalVj
	 4N1Cfr/gd/hAYoer+n2XSyuNsSM/L+JPWH8f8AmKra/Eea7NloaXgcBJvnAOfvTc29
	 y7ZPgoO5NqRX/VHHPR9sOQslEYHfHCOXJZRIDgyoTNiIJvlR+Iu1cfijIcEBA4//eB
	 gFBCtql0PM9K9N4r3VM9KoUP1YYPpH49tAT8vJTiI3Jar0W6Ok6247tiZd0AizSglW
	 Fidrk+NhjkBs/IyFrnBBZDFVU1NrPkwf0bcdpGIODSeJRjD/OFECbl6g1o40zbDcGr
	 y3r8c6h/yMeqw==
Message-ID: <sashiko-outbox-267145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (core) Only set show/store callbacks when
 permissions allow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, "Hardware Monitoring" <linux-hwmon@vger.kernel.org>
In-Reply-To: <20261213182407.658483-1-linux@roeck-us.net>
References: <20261213182407.658483-1-linux@roeck-us.net>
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
Date: Sun, 13 Dec 2026 18:28:52 +0000

> When generating sysfs attributes in hwmon_genattr(), the hwmon core
> unconditionally assigns both dattr->show_const and dattr->store_const
> regardless of the file mode returned by hwmon_is_visible().
>=20
> Sysfs and kernfs do not prevent privileged userspace from broadening
> attribute permissions via chmod (e.g., "chmod 0644" on a read-only
> attribute or "chmod 0444" on a write-only attribute). Because
> dev_sysfs_ops always provides both dev_attr_show() and dev_attr_store(),
> opening a chmod-broadened attribute succeeds, and subsequent reads or
> writes invoke hwmon_attr_show(), hwmon_attr_show_string(), or
> hwmon_attr_store(). This passes unexpected operations to drivers that do
> not expect reads on write-only attributes or writes on read-only
> attributes, and causes a NULL pointer dereference if the driver does not
> implement the corresponding ops->read, ops->read_string, or ops->write
> callback.
>=20
> Only populate dattr->show_const when read permissions (mode & 0444) are
> set and dattr->store_const when write permissions (mode & 0222) are set.
> Because hattr is zero-allocated, unsupported callbacks remain NULL, so
> dev_attr_show() and dev_attr_store() reject such accesses with -EIO
> without invoking hwmon callbacks, matching the behavior of standard
> DEVICE_ATTR_RO/WO attributes.
>=20
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/linux-hwmon/sashiko-outbox-266975@kernel.=
org/
> Fixes: d560168b5d0f ("hwmon: (core) New hwmon registration API")
> Cc: stable@vger.kernel.org
> Cc: Emfox Zhou <emfox@debian.org>
> Signed-off-by: Guenter Roeck <linux@roeck-us.net>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213182407.6584=
83-1-linux@roeck-us.net?part=3D1
