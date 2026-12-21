Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846498;
	b=KvW41YW/bcYQlr16uOQp3OVJdcwNx+VlMGIcV4pDobIsg6nUgmwCUnTo2IMVOJBhcUXf
	 af2wmoBXaQrxXi6MM60tY/nzAD4Phk1au7dy+qRzRoM8A9y3VcRuVDOs+ZB35ASTKmbUv
	 8JoLrRTY0BXgFfEzAtq1Nkvns+Cj2SXFYn2xiKZ9ugk5xt15rh7DOMgbAukeS+ZGeot62
	 ZXm1TQZtPQ7J4Ys6GaPY+yaYkM7UVu4dTfkwFvthgkIV4/HtKLHmUB57DrENbCLofHNyq
	 qPSEwZDf2MDwitfurO4dsz+Rh2vVKYfesSvjoKl5BZ5L3MZyhy4x0CSMkBfA1FPiEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aqcDckam7XlRZ5mKw3+XV8P70sx+LOzyzgGI+q6fs98=;
	b=zPeQjIDhYn6OBVW9J46uxe+Sdb8vHzAifeJlWJV+PVdBNpfGt+nYTEvdlzatKfRXFmij
	 ftYXC4FyJjUVZyeH6uAd6UulTIV2tggRvsfIuYkmYb93K9xLLHwKwwFEAaQJjdBuxc18i
	 RieO8eI4gyedo8FSWQiCdaD1AG93U6xprWqqsAqN2Y3Vsv1EDJHW90xEhNl2Ju7FL7tcd
	 7l/OOmwRY66PXz8l3gW7YWdkRT3lsubS03c7LLU+qb+lFOCIatOWhLFhwsl76AoJ9C7Xl
	 KcTFWTwWWZL8uNo3C62UGymA6CMivTsG1mznzz+e4aiGgXKeR39RsJyOT84fv+7NDoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCWpjuTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67776606A336
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 09:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCWpjuTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324A11F000D9;
	Mon, 21 Dec 2026 09:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846498;
	bh=aqcDckam7XlRZ5mKw3+XV8P70sx+LOzyzgGI+q6fs98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HCWpjuTnqX2uHZV4DrGtsxqqjWwqKfqkbp4750lYTJAId019uo2lc8XhpVdOAQZbZ
	 AGwe3qbVd2RgDlCLmIo2YNTTjs/wxI9ZTVSUtvhimFeA+w1IePDzT3PSuqW/oeCVJ6
	 3E696iTr0WFAGe6mn8bX9/BWPyihO33X88F8dMCuVaJFoQhDxZs13bjsH1h/Jw7IQs
	 GzSFvVnbDY5RhMP2HBoHJQI401KnN4fos10sbl5FtXfL8ZYv4MZ98/oaf7Of3QPcFU
	 7rbB2AcXqvhWogth87G8TnQRY4YrMEj9EiB9zp9/P0z7VJGBMkAvuCD2gXNWYYcgJc
	 oF/1+qYM9f9xw==
Message-ID: <sashiko-outbox-281369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] hwmon: (it87) Fix in5 and in6 high limits on
 IT8696E
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221092829.1053733-5-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
 <20261221092829.1053733-5-brian@bmak.me>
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
Date: Mon, 21 Dec 2026 09:48:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] hwmon: it87 exposes and writes non-functional in5_min/in6_min on
  IT8696E
- [Low] hwmon: set_in() stores unclamped high limit before clamping in
  data->in
--

commit a0d0ef70b05727edc7fc6595c813c2777587bad5
Author: Brian Mak <brian@bmak.me>

hwmon: (it87) Fix in5 and in6 high limits on IT8696E

This patch caps the in5 and in6 high voltage limit registers on the
IT8696E to 0x7f (1.524 V) in set_in() and it87_check_limit_regs(), and
documents the limit behavior in Documentation/hwmon/it87.rst.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index 3590a85fb3972..0325eb5607d5c 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c

[ ... ]

> @@ -1242,6 +1254,10 @@ static ssize_t set_in(struct device *dev, struct d=
evice_attribute *attr,
>  		return err;
> =20
>  	data->in[nr][index] =3D in_to_reg(data, nr, val);
> +	/* Clamp the high limit (index 2) to what the chip supports */
> +	if (index =3D=3D 2)
> +		data->in[nr][index] =3D min(data->in[nr][index],
> +					  in_high_limit_max(data, nr));
>  	it87_write_value(data,
>  			 index =3D=3D 1 ? IT87_REG_VIN_MIN(nr)
>  				    : IT87_REG_VIN_MAX(nr),

[Severity: Low]
Can a concurrent show_in() read an unclamped high limit from
data->in[nr][index]?

show_in() reads data->in[nr][index] after it87_update_device() drops
data->update_lock, so writing the unclamped value to data->in[nr][index]
before clamping exposes an out-of-range limit to readers:

CPU0                                CPU1
set_in()                            show_in()
  it87_lock(data)                     it87_update_device(dev)
  data->in[nr][2] =3D in_to_reg(...)      /* drops update_lock */
                                      in_from_reg(..., data->in[nr][2])
                                        <-- reads unclamped value
  data->in[nr][2] =3D min(...)

Computing and clamping the register value in a local u8 before storing
it to data->in[nr][index] once avoids publishing the unclamped value.

[ ... ]

>  static void it87_check_limit_regs(struct it87_data *data)
>  {
> -	int i, reg;
> +	int i, reg, high_max;
> =20
>  	for (i =3D 0; i < NUM_VIN_LIMIT; i++) {
>  		reg =3D it87_read_value(data, IT87_REG_VIN_MIN(i));
>  		if (reg =3D=3D 0xff)
>  			it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
> +
> +		high_max =3D in_high_limit_max(data, i);
> +		reg =3D it87_read_value(data, IT87_REG_VIN_MAX(i));
> +		if (reg > high_max)
> +			it87_write_value(data, IT87_REG_VIN_MAX(i), high_max);
>  	}

[Severity: Low]
Should it87_check_limit_regs() skip IT87_REG_VIN_MIN(5) and
IT87_REG_VIN_MIN(6) on IT8696E, and should it87_in_is_visible() hide
in5_min and in6_min?

Since low limits for in5 and in6 have no effect on IT8696E and no
datasheet is available, this loop still overwrites registers 0x3b and
0x3d from 0xff to 0 on probe and resume.

Leaving in5_min and in6_min visible in it87_in_is_visible() also exposes
writable sysfs attributes for an unsupported feature, contrary to
Documentation/hwmon/sysfs-interface.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221092829.1053=
733-1-brian@bmak.me?part=3D4
