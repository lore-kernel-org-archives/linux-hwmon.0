Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938564;
	b=jp7KxkGjrrk2h/HgXgaY9xtxQdoDlX2hzpuvZChjazxRNC1me/nHKy3sRF52AZG7c+lQ
	 +8dpYYtvh8wp1Oekz5Ud4wFaZlwRcVmppvwGrI3C/BrZGYf4bD6HlmTvUXnn2HQEVn79l
	 m9pQRP8xJGR66dt3MxSbZlHo5nHNbloQoSDXcvwwKbdwv/20VcFPIknjHB8tPxG7lX9Op
	 UIRkBKhEem8zR6Xu9bj/uteWgL7apLytRSjzzHMhizEweJgLsKrn0ZT56H77cQkQKwm1A
	 UTmkupbPmTdy2+v1s13Yz3mvnBAktAwdcAFjiDUDASNDZ1SPYhQC5UrDFnn1Ac2NPdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=irFLqXoXeKnfm7JzMsHARqjFveVWUyz9ukbLxCT1Z38=;
	b=jljupqkf6KkRvEGtEW0wxT6f7pfRde7zssNTixOeohEMslYDSy67NaMdHeLozXEOBMcA
	 +qug8u28+ZuQwqs1og7Jf/ttsTUClfgQILcqgVxckEb3yIAHMT6kvAh8ideyZ4e/RCG6u
	 77csz0a4RFDYsuB4G2/mRVDUpgeed773ZPuCpU0e6ZtciGi/vdMlDaR+31PZInb9dQkPZ
	 KUyHi6MesLLm+uK5RtQ7Xbs8MkkzecNSnCWU/+3XKdPUSaMqjbUpj5b1rnry6sGUW1gov
	 2h88HPw+sh9+6wPbj9MyINpwpqDjan9q++5AXgAC51EQL1bk8iBXGr4JXIyjSVcsdQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dM9RE0Gp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48A6606A31A;
	Tue, 22 Dec 2026 11:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dM9RE0Gp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C7E1F000D9;
	Tue, 22 Dec 2026 11:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938564;
	bh=irFLqXoXeKnfm7JzMsHARqjFveVWUyz9ukbLxCT1Z38=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dM9RE0GpOq8Fe8Se88W795q/Q5RObKB+KO6ayIXN6/ut7hgg4JFzzVDWMV34tKLw4
	 f0tOYwNET3BcETOS6aBJqV7YutQ9aLh2YTH1D4Fm4m/vtmEzNpwKd6CXMSWLktUASN
	 sJMTqmZs0azINeiVwy8E0GA0hYvO76LmQ5IPqK6VIm4px+v1oUi3jhs339NT1bAD3P
	 eXIKipZwlenG1hwbH9ctM3T/0Z+eDbILj05C76Bv621xDJ9xpy8AVtJZ9rGsNhhogk
	 YCst/zDqoXNtJdhn+7+CV1fWzrQxsgTyasTSP7UL7Cie6skN9skZjoMh6o9+RO82Mq
	 GWDV/HzvTb00g==
Message-ID: <sashiko-outbox-284187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] misc: amd-sbi: add DIMM thermal sensor support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akshay Gupta" <Akshay.Gupta@amd.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222111012.35092-4-Akshay.Gupta@amd.com>
References: <20261222111012.35092-1-Akshay.Gupta@amd.com>
 <20261222111012.35092-4-Akshay.Gupta@amd.com>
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
Date: Tue, 22 Dec 2026 11:22:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] misc: amd-sbi: sbrmi_read() returns -EPROTOTYPE on
  unpopulated DIMM channels
- [Low] misc: amd-sbi: unnecessary devm allocations for static DIMM
  labels and IDs
--

commit c68be3598fcab0e1582287e73d1d421c6130bd23
Author: Prathima Lk <Prathima.Lk@amd.com>

misc: amd-sbi: add DIMM thermal sensor support

This commit adds hwmon DIMM temperature sensor support to the AMD SB-RMI
driver using mailbox command 0x48, exposing up to 32 channels configured
via optional firmware properties.

> diff --git a/drivers/misc/amd-sbi/rmi-hwmon.c b/drivers/misc/amd-sbi/rmi-=
hwmon.c
> index f4f015605daae..7dc8620918b78 100644
> --- a/drivers/misc/amd-sbi/rmi-hwmon.c
> +++ b/drivers/misc/amd-sbi/rmi-hwmon.c

[ ... ]

> @@ -22,29 +117,52 @@ static int sbrmi_read(struct device *dev, enum hwmon=
_sensor_types type,

[ ... ]

> +	} else {
> +		switch (attr) {
> +		case hwmon_temp_input:
> +			if (!sbrmi_dimm_channel_valid(data, channel))
> +				return -EINVAL;
> +			msg.cmd =3D SBRMI_READ_DIMM_THERMAL_SENSOR;
> +			msg.mb_in_out =3D data->dimm.dimm_ids[channel];
> +			ret =3D rmi_mailbox_xfer(data, &msg);
> +			if (ret =3D=3D -EPROTOTYPE)
> +				dev_dbg(dev, "FW error code:0x%x\n",
> +					msg.fw_ret_code);
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
>  	}
>  	if (ret < 0)
>  		return ret;

[Severity: Medium]
Should sbrmi_read() translate -EPROTOTYPE to a standard hwmon errno such
as -ENODATA or -EIO before returning it to userspace?

rmi_mailbox_xfer() returns -EPROTOTYPE on firmware errors so that
apml_mailbox_xfer() knows to copy msg.fw_ret_code back to ioctl callers,
which hwmon sysfs cannot convey.

Because sbrmi_init_dimm_config() exposes all 32 channels when
amd,dimm-ids is absent, reading any unpopulated DIMM slot or unsupported
sensor returns -EPROTOTYPE to monitoring tools.

[ ... ]

> @@ -110,9 +262,57 @@ static const struct hwmon_chip_info sbrmi_chip_info =
=3D {
>  	.info =3D sbrmi_info,
>  };
> =20
> +/* Label each channel by its DIMM number, not by the address it queries =
*/
> +static int sbrmi_init_dimm_labels(struct device *dev, struct sbrmi_data =
*data)
> +{
> +	int ch;
> +
> +	data->dimm.labels =3D devm_kcalloc(dev, SBRMI_NUM_DIMM_CHANNELS,
> +					 sizeof(*data->dimm.labels), GFP_KERNEL);
> +	if (!data->dimm.labels)
> +		return -ENOMEM;
> +
> +	for (ch =3D 0; ch < SBRMI_NUM_DIMM_CHANNELS; ch++) {
> +		if (!data->dimm.dimm_ids[ch])
> +			continue;
> +		data->dimm.labels[ch] =3D
> +			devm_kasprintf(dev, GFP_KERNEL, "DIMM_TS%d_UMC%d",
> +				       ch / DIMM_CHANNELS_PER_TS,
> +				       ch % DIMM_CHANNELS_PER_TS);
> +		if (!data->dimm.labels[ch])
> +			return -ENOMEM;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Can these labels be a static const char * const table instead of up to 33
separate devm allocations per device?

The "DIMM_TS%d_UMC%d" strings depend only on the channel index, so a
compile-time table would remove struct sbrmi_dimm_config.labels,
sbrmi_init_dimm_labels(), and its allocation error paths.

Similarly, dimm_ids is a fixed 32-byte array that could be embedded
directly in struct sbrmi_dimm_config instead of allocated with
devm_kcalloc().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111012.3509=
2-1-Akshay.Gupta@amd.com?part=3D3
