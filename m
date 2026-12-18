Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577944;
	b=YEcE7nTeDcgo23AlmGqgSxdTKjxnhDGdfPc6CRXvrhKER4i+ER8DDd3xxc8WcSPmFOEO
	 8l6CkDSbjEPIfzzNwKng3rf2g3u76/jGLlHNEMuDfO9oxPKtvyx1HMa7G/50PCS161Glz
	 YWuOEiFooEArKK63UPAgJsBZwBq+tCcXS32uQdMOkoFg3GnJ+cSwohewZlADBvuaE5WiP
	 Gb3Srp6dB8Y3rfwXz5f9siiELahTPPwjsu35mefcG6iunTX0778hLLv5rUh0viKQEobbA
	 a4L+KXIHnQ+5lK3phKsOlJA4gCQLuaC3LqQe7sIiVkqQoeg62tLf1q/kfBvs4gPIkBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=go5QwIRPF6/h3cdPcu2yLjk+jq4Hi+NX7/T9asBVgAs=;
	b=UdFqegpYMOmit+2I8pwKbOfvpiWp+4j8AHrfb/3AaiBzmAIv0QrYhwJjAc4sFz6ulNhF
	 s/aWzS8co/Ffq8Mot0pxOlXqlcVxvTVDMjCuc5/1Y3vUVXlpQEnljpt1X5QdPivZAV2/4
	 QC/wasF6vrob1cBAww0ysTaEMu9+hEVsLw3KwKMLctOY5JLbZ9BKbTlLr7w0Jw1D3r78K
	 GtXp19YStnUTvt4vt9gDO2NM3GxzIS6yFaR60GMaPumm0H9VL/lV8PlcjqFbPq0XHASzL
	 Yiysw1mgYfJjQvaTPe0WIR8N0UCeSUoAnQeiejEA2wSKuhMzRAjpHZzezgOeqlmzjmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PG9qfloo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561BC606A336
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PG9qfloo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1981F000D9;
	Fri, 18 Dec 2026 07:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577944;
	bh=go5QwIRPF6/h3cdPcu2yLjk+jq4Hi+NX7/T9asBVgAs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PG9qflooNo8aH1XHV6hnYDt1mhhF3vPGTfY6mTMkwAN1pQY7ZGsTyAcmKbQIDMrTj
	 AhK5aHM5nnh+AQZsGDE0WBDvTKkcmpGWj7J8NP9kD3MjH84UMWhGHDwF/Krm7nWjlA
	 xEa2ijktnLmxZHjKUzX6HxdYW4qKsRPHukX5s7AMMSsWjgZS4v3C2k3t2jJlVvW4pN
	 xJddY3gtj3xrildSlo17Hcd3jlfaRl4VJu5QOBeUBc10E2ZJpMgxDqUVaGrCIdC0er
	 ODT+ApWRG4Z7ezbudo4kWIz7vpzjE3m0YKYIkSANQuj+I+PGe7krTn6qqZbyivaZDA
	 40wHj8paEUzmw==
Message-ID: <sashiko-outbox-276884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] hwmon: (fsp-3y) Mark pages as virtual and route all
 ops via set_page()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arthur Korn" <akorn@google.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <9379cf4ea5be5e777fb860a724445a9c13ebcad7.1797575972.git.akorn@google.com>
References: <cover.1797575971.git.akorn@google.com>
 <9379cf4ea5be5e777fb860a724445a9c13ebcad7.1797575972.git.akorn@google.com>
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
Date: Fri, 18 Dec 2026 07:12:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: (fsp-3y) raw -ENODATA in new ops triggers duplicate
  SMBus transfers
--

commit e650f00a9db40ee1795ec1c8b3f66ea7d64e05db
Author: Arthur Korn <akorn@google.com>

hwmon: (fsp-3y) Mark pages as virtual and route all ops via set_page()

This commit marks all fsp-3y pages with PMBUS_PAGE_VIRTUAL, translates
-ENODATA to -EIO in set_page(), and adds read_block_data, write_byte,
write_byte_data, and write_word_data callbacks that call set_page() before
issuing the SMBus transfer.

> diff --git a/drivers/hwmon/pmbus/fsp-3y.c b/drivers/hwmon/pmbus/fsp-3y.c
> index acce713a1ca3a..27f1ecfaed094 100644
> --- a/drivers/hwmon/pmbus/fsp-3y.c
> +++ b/drivers/hwmon/pmbus/fsp-3y.c

[ ... ]

> @@ -169,6 +169,53 @@ static int fsp3y_read_word_data(struct i2c_client *c=
lient, int page, int phase,
>  	return rv;
>  }
> =20
> +static int fsp3y_read_block_data(struct i2c_client *client, int page, u8=
 reg,
> +				 char *data_buf)
> +{
> +	int rv;
> +
> +	rv =3D set_page(client, page);
> +	if (rv < 0)
> +		return rv;
> +
> +	return pmbus_read_smbus_i2c_block_data(client, reg, data_buf);
> +}
> +
> +static int fsp3y_write_byte(struct i2c_client *client, int page, u8 valu=
e)
> +{
> +	int rv;
> +
> +	rv =3D set_page(client, page);
> +	if (rv < 0)
> +		return rv;
> +
> +	return i2c_smbus_write_byte(client, value);
> +}
> +
> +static int fsp3y_write_byte_data(struct i2c_client *client, int page, in=
t reg,
> +				 u8 byte)
> +{
> +	int rv;
> +
> +	rv =3D set_page(client, page);
> +	if (rv < 0)
> +		return rv;
> +
> +	return i2c_smbus_write_byte_data(client, reg, byte);
> +}
> +
> +static int fsp3y_write_word_data(struct i2c_client *client, int page, in=
t reg,
> +				 u16 word)
> +{
> +	int rv;
> +
> +	rv =3D set_page(client, page);
> +	if (rv < 0)
> +		return rv;
> +
> +	return i2c_smbus_write_word_data(client, reg, word);
> +}
> +

[Severity: Medium]
Can these four callbacks trigger a duplicate SMBus transfer when the
underlying bus returns -ENODATA?

_pmbus_read_block_data() and _pmbus_write_*() treat -ENODATA from a chip
callback as a fallback to the default pmbus_*() transfer.  If an I2C
adapter returns -ENODATA on a short transfer (such as i2c-fsi), pmbus_core
issues the same write (like PMBUS_CLEAR_FAULTS) or block read twice.

Calling i2c_smbus_write_*() directly also duplicates the pmbus_core helpers
while bypassing pmbus_wait()/pmbus_update_ts() and PMBUS_VIRT_BASE handling
in _pmbus_write_word_data().

Since every page is marked PMBUS_PAGE_VIRTUAL and set_page() never returns
-ENODATA, these callbacks could simply return set_page(client, page) ?:
-ENODATA and let pmbus_core perform the single transfer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797575971.gi=
t.akorn@google.com?part=3D2
