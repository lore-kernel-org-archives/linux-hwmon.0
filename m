Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634005;
	b=fyGkoMTXcxiTZJ8CDhuITlJDlhRTH6G0iTGB1AQBtCjwt8dfSiWNfGPF2Sn4GrEP8GsY
	 tEnQKDYEdKiAGDfGW6pcJQwPF76JkARaFZAU3S4lHvMOIjLzWB61VfB+1VAV3xnnstVXp
	 8uhrFlFRrV9r9Pr/JF57CHsLEIj7kI5J0IJoPqTy9ZK/xUbuSUrMCRwp6ujNT4T+XNMH/
	 vHD9N9NETOmFUwnRBaVL+GnMYScRiCGtwuT1HMvBUM+cc+nqm+FiZZW5EJgCc6fX2AWb4
	 VS/N5IOmEFY7OGsGay9sFXGKFcX91Aq+SnWAg7x3URysyMSH+OzbpLFXEWJ1u6XdGrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634005;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4VEKJmgEEWC4i77bp++UsRYuzwTVGvRCx3o5EUpAGJM=;
	b=x6lwbjiHje/X38oRf79fik37CeUl2javseF5Vf8sgI6xDPp4ICoJKBKTqI7MiR/LqJcP
	 UtgPcmoMJkDi7hHxXBSy9j/UaLH45/K3ryunakEv+GuLy6FKtK/Ew59y1o0fKl+a3YdSj
	 gRnLFZSAy5Ta9JSCOaL2uEYsmGK6lsIiR+3hJcXgGsBkd0jrYGmx7JFSvMgSO57Cb41HJ
	 cTMMGEPVc3JFxI4Eta1cTlsSTW2nc4Sid6i2J2IMoDBsECCrpjuNPZqUesfiMsL1vlDrt
	 +TS1DOKZpwQF/xTV+7XJdmW+Riv2OmPH8eg7ue2nmqxvy5jjgdIPGChRlxYsXQjc6WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnETlJ0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA51606A31F;
	Mon,  7 Dec 2026 09:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnETlJ0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E8841F00A07;
	Mon,  7 Dec 2026 09:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634004;
	bh=4VEKJmgEEWC4i77bp++UsRYuzwTVGvRCx3o5EUpAGJM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BnETlJ0Qm93kyQ9maRE2Cv0I7EoddrNDEiubY1uvmrC5vz1B3b44ijhib7chI0Yk1
	 /mOXGVQOc2C7OKtSBwrPHJdwoeyNRJ+YeWs4DL0Ebe6xuo+iwPBKasJA/wBgs4rt0k
	 fw07jPuR001hEYWfhWOhmIUaTLVt7FSCmwYC2RiH/nODWkccld0MGdan5jSaDDAjPD
	 rsXcfplvmgVlHOicmu/+Wlle40D/g02K1XeHQkRfhnH8yRX13Z3BWGYkn40tafBRCe
	 824UNK9V+wBGviAYrLZsI1xb+VpyXTqda2f82dQwV7ZYbNBZu78qE+30105ZrHbNSO
	 Nfdkqdg04Z6SA==
Message-ID: <sashiko-outbox-253643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] hwmon: add MPQ8746 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: wenswang@yeah.net
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207084202.1430938-2-wenswang@yeah.net>
References: <20261207084012.1430605-1-wenswang@yeah.net>
 <20261207084202.1430938-1-wenswang@yeah.net>
 <20261207084202.1430938-2-wenswang@yeah.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:00:04 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] hwmon: mpq8746_write_word_data() divides signed limits as
  unsigned u16
- [Medium] hwmon: mpq8746_read_word_data() lacks upper-bound clamp
  causing s16 wrap
- [Low] hwmon: missing closing angle bracket in mpq8746 MODULE_AUTHOR
--

commit 4ff2054b56a22d503b8f4fd0751ce01b69fc3264
Author: Wensheng Wang <wenswang@yeah.net>

hwmon: add MPQ8746 driver

This commit adds a PMBus hwmon driver, documentation, and MAINTAINERS entry
for the MPS MPQ8746 synchronous step-down controller.

> diff --git a/drivers/hwmon/pmbus/mpq8746.c b/drivers/hwmon/pmbus/mpq8746.c
> new file mode 100644
> index 0000000000000..e16b8cb0a1741
> --- /dev/null
> +++ b/drivers/hwmon/pmbus/mpq8746.c
> @@ -0,0 +1,247 @@

[ ... ]

> +static int mpq8746_read_word_data(struct i2c_client *client, int page,
> +				  int phase, int reg)
> +{

[ ... ]

> +	case PMBUS_READ_VOUT:
> +		ret =3D pmbus_read_word_data(client, page, phase, reg);
> +		if (ret < 0)
> +			return ret;
> +
> +		ret =3D DIV_ROUND_CLOSEST(ret * data->vout_scale, MPQ8746_VOUT_DIV);
> +		break;
> +	case PMBUS_VIN_OV_FAULT_LIMIT:
> +	case PMBUS_VIN_OV_WARN_LIMIT:
> +		ret =3D pmbus_read_word_data(client, page, phase, reg);
> +		if (ret < 0)
> +			return ret;
> +
> +		ret =3D ret * MPQ8746_VIN_OV_UINT;
> +		break;
> +	case PMBUS_IOUT_OC_FAULT_LIMIT:
> +	case PMBUS_IOUT_OC_WARN_LIMIT:
> +		ret =3D pmbus_read_word_data(client, page, phase, reg);
> +		if (ret < 0)
> +			return ret;
> +
> +		ret =3D ret * MPQ8746_IOUT_OC_UINT;
> +		break;

[Severity: Medium]
Can these scaled reads overflow s16 and wrap to negative values in
pmbus_reg2data_direct()?

Writing a large positive limit clamps to S16_MAX (32767) in
pmbus_data2reg_direct(), which mpq8746_write_word_data() rounds up to 4096
(or 2048 for IOUT).  Reading that back multiplies to 32768 (0x8000), which
pmbus_reg2data_direct() sign-extends as (s16) to -32768.

PMBUS_READ_VOUT similarly scales the unmasked 16-bit read without clamping
to S16_MAX.  Masking and clamping the scaled values to [0, S16_MAX] on read,
and capping the rounded values on write, would prevent the wrap.

[ ... ]

> +static int mpq8746_write_word_data(struct i2c_client *client, int page, =
int reg,
> +				   u16 word)
> +{

[ ... ]

> +	case PMBUS_VIN_OV_FAULT_LIMIT:
> +	case PMBUS_VIN_OV_WARN_LIMIT:
> +		ret =3D pmbus_write_word_data(client, page, reg,
> +					    DIV_ROUND_CLOSEST(word,
> +							      MPQ8746_VIN_OV_UINT));
> +		break;
> +	case PMBUS_IOUT_OC_FAULT_LIMIT:
> +	case PMBUS_IOUT_OC_WARN_LIMIT:
> +		ret =3D pmbus_write_word_data(client, page, reg,
> +					    DIV_ROUND_CLOSEST(word,
> +							      MPQ8746_IOUT_OC_UINT));
> +		break;

[Severity: Medium]
What happens when a negative limit is written to in1_max, in1_crit,
curr1_max, or curr1_crit?

pmbus_set_sensor() parses signed sysfs input and pmbus_data2reg_direct()
returns negative values as two's-complement s16 cast to u16 (0x8000..0xffff=
).
Because word is u16, DIV_ROUND_CLOSEST() uses unsigned division and programs
a large positive threshold (such as 0x2000 for -100 mV) into the controller.

Interpreting word as s16 and clamping negative values to 0 (or returning
-EINVAL) before dividing would avoid misconfiguring the hardware limits.

[ ... ]

> +MODULE_AUTHOR("Wensheng Wang <wenswang@yeah.net");

[Severity: Low]
This isn't a bug, but MODULE_AUTHOR is missing the closing '>' on the email
address.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207084012.1430=
605-1-wenswang@yeah.net?part=3D2
