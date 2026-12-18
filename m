Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615011;
	b=LK/14rvi7YDq4nQEOAS/eWEZ1QNYjyW/uJ4CAMtMkL6eiZ9KEOWUQNtPa0spvwY/cnxO
	 AHa0maHkN3y9Y0ufcN9xq9ZyDqRNuBRJODYZdwvpHI1DzZBbSZWMtPqZKTQBLKOEYbEHK
	 rBFOtXQZmdSUsSvX6aXMcEOooKrxHUNSZ7FNkfJADFv+JnM+/iUq6X6XAm8F5oIfqKqLr
	 Z0rbzJDa33xlMHD99JkQ2HRNJzWd0WY5k6VnOYt6W0uxoDoTddeqekT77byRtHZJ8jmGl
	 5yphatN1HDL26ct49lF8aLgyR5DZqxWNsHS2w1hIttGx9zDcUoM4d0v1yejHPZyP94w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8IL1bsOSCg3FSFKP6oS+zK9jqluWReIdwUifujgIgzU=;
	b=cqQcYExm3f9SBXH/5ofJhWIDGCpWFZ8BPtG77BY+c2H+kcBgmBPYlw+3T4a9bFxu7HR5
	 JedOB4+qtvLpVnLor2SddEcvdB7usheY+8+9lnRs0IC9LTENwsxIQwyqgAwTU0WK1Yx8c
	 83Rp1jQqfKWnTliAq9n/rJRyWz9O6Rj8LofRn13MWRpUfnM+ggTvJ4L4bhdkzXO3wyl74
	 lhnBFVYKeBFkkGlOdZxldIDj/kK3+4ELHO3zKu3xmIdEiLUfJBLvtXwb6B6OxS6RYwSzy
	 69B+XasrWD1P2AAgg86P4Bu0V5MHVhd6dQDiE/wG2y5HAaQRDH+yx5RUXzG6iK07/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5yjvyJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5795F606A32E
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 17:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5yjvyJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C94091F000D9;
	Fri, 18 Dec 2026 17:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615010;
	bh=8IL1bsOSCg3FSFKP6oS+zK9jqluWReIdwUifujgIgzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m5yjvyJ5k7Q4NHzxPNGEOfkHkvbB+K9YbuHPqDuQjuSMgHdhortD59ReXFgCWJr9p
	 pb9igJ+PN683sf+3TOeZ3dk6QpLGwomvAMjywtcAF3k7awKmS4ltMpso7twrv8Z0JQ
	 6hNz7wxBsR5Q+C2Ba0J0BmGzsu382lL1fjwem1bSqB5YrHF6/2akGSynHHHk7uG5u8
	 We//2Un0wbc0dy9zyj1a0Q6M8EO7VSM02/2ejIs+Sch1+j8lBcpS/iKogdQyv4Dh+E
	 7Mhe6HMIKwKzAo9LTIuMFUr9vTaBxNNjNsHaM90Z5JjnA3EKzbMfB/PtmMKBAAz2be
	 OugzCtd4Qt3/Q==
Message-ID: <sashiko-outbox-278305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] hwmon: (ina2xx) Fix INA234 power LSB factor
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UHJhZGhhbiwgU2FubWFu?= <sanman.pradhan@hpe.com>
Cc: =?utf-8?b?bGludXgtaHdtb25Admdlci5rZXJuZWwub3Jn?= <linux-hwmon@vger.kernel.org>
In-Reply-To: <20261218172425.1143791-1-sanman.pradhan@hpe.com>
References: <20261218172425.1143791-1-sanman.pradhan@hpe.com>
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
Date: Fri, 18 Dec 2026 17:30:10 +0000

> From: Sanman Pradhan <psanman@juniper.net>
>=20
> Commit eeca1114d1e2 ("hwmon: (ina2xx) Shift INA234 shunt and current
> registers") changed shunt_div for INA234 from 400 to 25 and shifts the
> shunt voltage and current registers right by four bits. With that,
> current_lsb_uA, which is derived from shunt_div, is the LSB of the
> 12-bit current value and 16 times larger than before. power_lsb_uW is
> derived from current_lsb_uA, but power_lsb_factor was left at 32. As a
> result, power1_input and power1_crit read 16 times too high, and a
> value written to power1_crit programs an alert limit 16 times too low.
>=20
> The power register is a 16-bit value and is not shifted. Per the INA234
> datasheet (SBOS844D, section 7.1.2, equation 4) its LSB is
> 2 x CURRENT_LSB, with CURRENT_LSB the LSB of the 12-bit current value.
>=20
> With the example in table 7-4 of the datasheet (8 mOhm shunt,
> calibration 2048, power register 7188), the driver currently reports
> 1150 W instead of 71.88 W.
>=20
> Set power_lsb_factor to 2 to fix both problems. Reading and writing
> power1_crit both use power_lsb_uW, so no other change is needed. Shunt
> voltage, bus voltage and current readings are not affected.
>=20
> Fixes: eeca1114d1e2 ("hwmon: (ina2xx) Shift INA234 shunt and current regi=
sters")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanman Pradhan <psanman@juniper.net>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218172425.1143=
791-1-sanman.pradhan@hpe.com?part=3D1
