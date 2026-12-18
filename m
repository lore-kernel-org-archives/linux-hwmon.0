Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620755;
	b=Hh97kPj2Jswzz0GMujdZ6BwQvLjEqk53035KL2Nh4saSWbYVOCo2UkPdmKXogBKd1H6A
	 v6VPZlCtVNEVFblA4nHlXZYb7zf7ouvfqSJaj4SIUaP5df7UFlxwYxcL+ctjC0DTxWnJK
	 CxZllphOukB/tmsGx0jhdNpPX7mo1jEN1gQ11+bw4H3AGdEdny4QuBS+R1ViS/+6+O+gn
	 Mjut5zOq1zz+VY/eAQJ+TKKeM7SkMcAj69V9kwn7LA/bHBTz8bNFwA78FE1LIO0IH/T8u
	 TInUhWwICLV/9/etatB8gJM2DxTUokIxDeTQqu+ki/yKSmY34rywnAhHGSn46WF0eKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W7CoVEnpb8b2FfG3+CpCz4zdaTp6gwlATShI8QZYzIs=;
	b=gEgfnkzQHk032cfOrhy9zRrALxRG99BtTgFMsmtzn2FYARhsVOirMkUUug5W9waf14q+
	 MxhtjPiiZi+0w2rI6iOTQ+yblrDawcjr+1ZkBrEAi5EOu2yKwdILnEM3BK1J765g/0DVT
	 skLHiKKTWtFT79D60MtTvLDZLi1TUt753iZC2n437o13AQOigU+rH/MZBfejNxhw0LuQX
	 Zj4VLnEBic4JwAJC1SfmU3kogWuozUo4NkNNI2E+Yq/M7GBDgtZx1Mc0mq6lV03PT9/7i
	 L15tIt1YvWIQIpQSLIyIxgFXmhpmd9F07ZohY5iPoL63BjnFuxRCoA7bBQeE9lMOruA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfKwfqmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEA0606A331
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 19:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfKwfqmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDEBA1F000DB;
	Fri, 18 Dec 2026 19:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620754;
	bh=W7CoVEnpb8b2FfG3+CpCz4zdaTp6gwlATShI8QZYzIs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dfKwfqmjW/IM1nNVsCMDLUfqsO6Q68Ki5yrg9N2u3Og1+eAgAXL5Dx792b6NH0SR4
	 WhPxmcpY3863Lo4HtXoCNmHbF8ZnCCC4KgG6CfpysUELiEwvFiRMxg01ykaGpTdeYG
	 1rjnWBcLDTCYEBBxhFXaW9OCJSZpjQpXJeXYeRrS1kE8X5F49mmctcmHWD4yL6arTo
	 B0zOULz0pwnn3H8PhordjcBm991oHdc4pIJ5kkgKS2nNFf+3hCviuhjlXFxzNNz8t5
	 kGfc0X/zUFuskpnd+RojaEdecA+0cKaufKhN0tnVL8or3G9bHnK/H/EYWRqNEs/QzU
	 x77SnVO/blGCw==
Message-ID: <sashiko-outbox-278474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC/RFT PATCH 3/3] hwmon: (core) Add IIO subsystem
 registration support (HWMON_C_REGISTER_IIO)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261218184630.3957362-4-linux@roeck-us.net>
References: <20261218184630.3957362-1-linux@roeck-us.net>
 <20261218184630.3957362-4-linux@roeck-us.net>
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
Date: Fri, 18 Dec 2026 19:05:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] hwmon: world-readable IIO sysfs bypasses restricted
  is_visible modes
- [Medium] hwmon: monolithic priv_size causes high-order kzalloc in
  hwmon_iio_register()
- [Low] hwmon: signed 64-bit overflow in IIO hysteresis conversion
--

commit ecb0d5ffedb9ea0c07a9285a4dfa339f65274390
Author: Guenter Roeck <linux@roeck-us.net>

hwmon: (core) Add IIO subsystem registration support (HWMON_C_REGISTER_IIO)

This commit introduces CONFIG_HWMON_IIO and HWMON_C_REGISTER_IIO so with-in=
fo
hwmon drivers can automatically register a corresponding IIO device with
sensor channels, attributes, events, and triggered buffers.

> diff --git a/drivers/hwmon/hwmon_iio.c b/drivers/hwmon/hwmon_iio.c
> new file mode 100644
> index 0000000000000..266da8e5abcc6
> --- /dev/null
> +++ b/drivers/hwmon/hwmon_iio.c
> @@ -0,0 +1,1641 @@

[ ... ]

> +static int hwmon_iio_read_attr(struct device *hdev,
> +			       const struct hwmon_iio_attr *hattr,
> +			       int channel, s64 *val64)
> +{
> +	struct hwmon_device *hwdev =3D to_hwmon_device(hdev);
> +	long val;
> +	int ret;
> +
> +	if (hattr->attr =3D=3D HWMON_IIO_ATTR_NONE || !(hattr->mode & 0444) ||
> +	    !hwdev->chip->ops->read)
> +		return -EOPNOTSUPP;

[Severity: Medium]
Can this expose owner-only or group-only hwmon attributes as world-readable
through IIO?

In drivers/iio/industrialio-core.c, iio_chan_attr_add() unconditionally sets
0444 on every readable IIO channel, label, and event sysfs attribute, where=
as
hwmon_genattr() preserves the exact mode returned by is_visible.

Because hwmon_iio_set_attr(), hwmon_iio_read_attr(),
hwmon_iio_read_samp_freq(), hwmon_iio_read_oversampling(),
hwmon_iio_read_label(), and hwmon_iio_register() accept any bit in 0444, a
driver that restricts an attribute to 0400, 0440, 0600, or 0640 (for exampl=
e,
to limit energy or power side channels) would have it exposed as 0444 to
unprivileged local users via IIO.  Requiring world-readability (mode & 0004)
or enforcing an equivalent permission check on read callbacks would preserve
the driver's read restrictions.

[ ... ]

> +		ret =3D hwmon_iio_read_attr(data->hdev, &thresh->val,
> +					  ch->hwmon_channel, &limit);
> +		if (ret < 0)
> +			return ret;
> +		target =3D (dir =3D=3D IIO_EV_DIR_RISING) ? (limit - val) :
> +						      (limit + val);
> +		if (target !=3D (long)target)
> +			return -EINVAL;
> +		return hwmon_iio_write_attr(data->hdev, &thresh->hyst,
> +					    ch->hwmon_channel, (long)target);

[Severity: Low]
Can limit - val or limit + val overflow signed 64-bit arithmetic on 64-bit
kernels?

When sizeof(long) =3D=3D sizeof(s64), target !=3D (long)target is always fa=
lse and
cannot catch overflow if limit is near S64_MIN or S64_MAX, which can trigger
UBSAN signed-integer-overflow or write a wrapped hysteresis value to the
driver.

hwmon_iio_read_event_value() has the same unchecked signed subtraction in
limit - hyst and hyst - limit.  Using check_sub_overflow() and
check_add_overflow() handles both 32-bit and 64-bit platforms.

[ ... ]

> +	off_chans =3D ALIGN(struct_size(data, chans, max_chans),
> +			  __alignof__(struct iio_chan_spec));
> +	priv_size =3D off_chans + array_size(total_chans,
> +					   sizeof(struct iio_chan_spec));
> +	off_scan_map =3D ALIGN(priv_size, __alignof__(unsigned int));
> +	off_scan_buf =3D ALIGN(off_scan_map + array_size(max_chans,
> +						       sizeof(unsigned int)),
> +			     sizeof(s64));
> +	scan_buf_size =3D array_size(max_chans + 1, sizeof(s64));
> +	priv_size =3D off_scan_buf + scan_buf_size;
> +	if (priv_size > INT_MAX)
> +		return -ENOMEM;
> +
> +	indio_dev =3D iio_device_alloc(hdev->parent, priv_size);

[Severity: Medium]
Can packing all four variable-sized arrays into priv_size cause high-order
kzalloc() failures in iio_device_alloc()?

iio_device_alloc() allocates iio_dev_opaque plus sizeof_priv with a single
contiguous kzalloc().  On 64-bit kernels, chans, channels, scan_to_chan, and
scan_buf total roughly 540 bytes per raw max_chans entry, exceeding
PAGE_ALLOC_COSTLY_ORDER (32 KiB on 4 KiB pages) at about 58 channels.

Under memory fragmentation, this can stall in direct reclaim or fail with
-ENOMEM, causing __hwmon_device_register() to abort and tear down the entire
hwmon device.  Since none of these arrays require physically contiguous
memory, allocating them separately with kvcalloc() would avoid high-order
allocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218184630.3957=
362-1-linux@roeck-us.net?part=3D3
