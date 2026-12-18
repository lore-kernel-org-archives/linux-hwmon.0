Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614587;
	b=p0JYtnYAx2E6jVwps7s/J7I0syQZHtavoyZua++LEww9daxlUPDGMIJCoBkx1DtevTyk
	 Y/5uwz+tKU222rN1L/SGCraxrAvG66JmKBvyddxLz07Uvktj4cV1H38FVtQYqvN1RtOp2
	 qVYhEypS1PCKl2OemSdlwO0lE3UpGg3s2yzE+j7MJWyLTJvkY7s9ps4CJEeuvVY4gOugx
	 VGDEhgwJuvnwrpvDvONu0sxZ2KCQcD/mDYK0bdAhIAEhuljF0jZrVanH8Ret8dDCuuFdc
	 0wXeF6sbkQkvRHUAkeqFUNQ5LSHFVKal/WPw9Zh+81JKn6EqhYU3k0q3gZZ+Oda3MFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LmXpktH2AnE3xWGQ/rJr8DBQacEloYaUTATKaC4QD8M=;
	b=zOAMj+YKQ6Jl7v5woZY6kKhNDzuYDQZgdRIcPw9pjJI+g0WPnR5r8j/HLl4ZWgLt4S74
	 PemIN5KhD3c0wPOEJjAG66ysCHf9zWiZoWYMxXr/tz+UcRSptMVBrigzGbbCFJVDo+LW9
	 Est/XarKIQlYEqYyo03GTiYaxjIW2aeqMQZ0uWalnbbOOH4Id1RxHMyFF0U8DlSQjgwbR
	 dUKQMDvNfkNmJ7aG03TFIQMVjY4kheAWky//DOReXTCUSl8jTT6jM9LOUxEYgKd3HKSry
	 M48Jw9lDRAhSssSNEVknKwEIq+JVyINvq9ITyCwsGqTPMvBPvkOClsbYOeRonkBY4hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU7jvBM7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4B1606A333
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 17:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU7jvBM7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F34AB1F000E4;
	Fri, 18 Dec 2026 17:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614587;
	bh=LmXpktH2AnE3xWGQ/rJr8DBQacEloYaUTATKaC4QD8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cU7jvBM73B8V8Wyw1ezlbTluXWoo1cAiD5i74nOzf4Woph/6ohuJTdP2ff/dKSIJ1
	 WgKaAEU/iF9t9bN4VytAUZQhI1hPf0yLQ7n4D3G64466OHr2YctHLT9FSY1XMyPc//
	 P4jzuWNJ1MItMWMRo1wrtvH0reW0H+zknG7EmieUrRF8J3npib07480Ppyzj7QQjy9
	 OwsUGDfx97ESfEhc0mZPeSB2hwhWun+KFmSPwZ8qkn2Zw/LkmNS/y0mryoPyZD37ex
	 YBVIeh2iEHwnviLJyp3qYeGcAePbZkAlzugYpZuHdIrYCnVZ8joIlCCSyTEzn5yWOI
	 +RioVUCZBM4CQ==
Message-ID: <sashiko-outbox-278296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/6] hwmon: (ds1621) convert to hwmon info API and
 add DT support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
References: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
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
Date: Fri, 18 Dec 2026 17:23:05 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1-3, 5, and 6: no issues found.
- Patch 4 ("hwmon: (ds1621) wait for nonvolatile writes"): 1 potential
  issue (1 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-ds1621-v1-=
v4-0-e85e803966fd@qq.com
