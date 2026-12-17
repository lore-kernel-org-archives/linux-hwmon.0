Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535642;
	b=4tc/OyL+xxwH9b1d9TzrF7gL8h3UFexFbqij8lS0sfxqZHTn22e4NHM4d3+ZMnpMy61U
	 eJsT/cY+gh9SwmofF8158CwnGwUADpaQtjRfOjh1DMIeWGDxA4AMkLhvSXguKmSSWwGWb
	 Dgho2p9FfzEU72Q3+1PndVN8wEM6X49ZBrPQfGrUQR+sYe8dkOAyHBai+cMikshc1M9++
	 MVEzqBkjpb1d1RJltQqVBeJwplRpbyQTaqwuWeFwu2YJBoQxCezMz9jPbU0oJNaybVHF/
	 vG8SxifDhoc0fR72oe+epISmHwOeBe7wueANSwdG2H8FLMMEUvQXka5Sh6cUVQr0TLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535642;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YNmtrmXVkMa2tZ3HXVaXjh7HBXxu/BYV6q3deBVBW8I=;
	b=KSbN1Fh3kmZQdqjs8kmoI0qwoobC6oyycsuahp1PeO0cIAT97rYjZOC8hzqIAIzKaU+G
	 I1GlBsdDi7JTdqRyn/7e1xMuoFveJFE6H42A7dxe0qPrNQhWgRpHbsjAgdLCJo8x71Au2
	 MRoNNPZJT4CXeLcr+dRHVl1YFsFarRC2iTtu5AO3Ntp+ykD5YA/GE0T77lQQRzEVZyAIS
	 okcibCP4FJkRoVhW56HOcjrsrcxEPRT+/OvgVoruzAkZnowWAyGqR2KLU3VYZ270JWZqu
	 dpwCGERMajM5PXgU0t+v7PPmYgxLk18jnX6TuTd35nggA2OKKs91em6GXuYG99/tU6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UX369+vq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409D6606A695
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 19:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UX369+vq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C893A1F000D9;
	Thu, 17 Dec 2026 19:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535641;
	bh=YNmtrmXVkMa2tZ3HXVaXjh7HBXxu/BYV6q3deBVBW8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UX369+vqjmvQ4d4S7B+f/6J+uvfyyVrqupm7BNXddD6G4glYEHVY6keWcV3sQ1h/V
	 1b2MubPLuZyI7tUWSr8BqLcfegIGH598fdUauHSieTVyBQuxJemAQ3US3MeNjfuQTr
	 VFR6ARwRFcSgIQCd0qcvMl3Ynjsc0dYQ5w+bQsW332wMks64C6+vJDkj2HFbCAjFla
	 EhuBQ1e8wYlrKXgsrtpckRz8Kowa9VMhdw/6/Y0EVUncaO45PmH8/LJ7Z8xUDrq+eM
	 jfPcFSldawQW8lFh3R9vTZhRo2mLvj6qN7W8fo5NYTnvM0XIw+cI6GhqKOYpxfsNiQ
	 hCZQzH7W1oT5w==
Message-ID: <sashiko-outbox-276050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (ina2xx) Fix INA234 power LSB factor
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UHJhZGhhbiwgU2FubWFu?= <sanman.pradhan@hpe.com>
Cc: =?utf-8?b?bGludXgtaHdtb25Admdlci5rZXJuZWwub3Jn?= <linux-hwmon@vger.kernel.org>
In-Reply-To: <20261217192055.1117785-1-sanman.pradhan@hpe.com>
References: <20261217192055.1117785-1-sanman.pradhan@hpe.com>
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
Date: Thu, 17 Dec 2026 19:27:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: ina2xx: commit message names power1_max instead of
  power1_crit
--

commit c902c565726152838ba7de547031c07b68be6ec6
Author: Sanman Pradhan <psanman@juniper.net>

hwmon: (ina2xx) Fix INA234 power LSB factor

This commit changes power_lsb_factor for INA234 from 32 to 2 so that
power_lsb_uW matches the 12-bit current LSB introduced by commit
eeca1114d1e2 ("hwmon: (ina2xx) Shift INA234 shunt and current registers").

> 12-bit current value and 16 times larger than before. power_lsb_uW is
> derived from current_lsb_uA, but power_lsb_factor was left at 32, so
> power1_input and power1_max are now 16 times too high.

[Severity: Low]
Should power1_max be power1_crit here?

ina2xx_info registers HWMON_P_CRIT rather than HWMON_P_MAX, and
ina2xx_power_read() and ina2xx_power_write() only handle hwmon_power_crit.

Also, while reading power1_crit reports a value 16 times too high, writing
it via ina226_alert_limit_write() -> ina226_alert_to_reg() divides by
power_lsb_uW and programs the hardware alert limit 16 times too low.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217192055.1117=
785-1-sanman.pradhan@hpe.com?part=3D1
