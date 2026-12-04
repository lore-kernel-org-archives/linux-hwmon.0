Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351279;
	b=h7jwZtt5jKzwLMryaFBMHbvIGJqn9qtbbwvVVWdEtmHfrV3nTWL37Zd5p/yvgMbqNwq+
	 Yi6rrSJBi6qolUYy6KUT7PbUDWWZK/I8KPy2XF7L9OGFHJmgt+gfvtdZBf1FE/bFV2Rzi
	 ue+WaSeO3gZsleENJI5aHDUeMikAUbUP4HY1ShUB8yNnwW8Vyb6dPQ01Y+JOD1r2pPoQ6
	 FUkcg6MZ5GwLtr0qwUjH0QzzqlRbJ9oD5DNOpW8S8tibtadG9D64fAaoIfquYfdnm9T9T
	 vlQaxq6RUxxXU5J3h9UYb4XyPY7Ln5JtDX0yo2WEHfxP2SZH+VIiHlHWSMvDikmaO6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3IjNg/umYeRbsEiIU+kGnwR8GP0Rykr9VS9TiXpqYLE=;
	b=Iv89FRXtBmLIiwHcqvUHfKqFBETNRsm1IlHwCUg79T/3WbkZXnvtHNNoV2G9LhyOZa3L
	 REqxoTWwk/hxfT0V8SQkiYbOwLSu/VYIRz6biOSeOb2i9I68GdLkFMLrwoRL7lTrsTMKU
	 COcZ88eQoRyTMlWMEn1wG9LpV1hlo7SvXn26ZePiIBM4XC7B17kLfWTmaK5TFcZfs0Bsa
	 9bo+viOjzrdTkSWdPMsYha6kANj0xOv2k1NUXSIPf3HdTzx+ezbPovlTl9oozxg8Zgo6t
	 BkPKJsIa5qIGC++647uZta7jqp3ZheMKim+1wDVD+S1inzwroA0K9dXDzMbTwwLUGZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muSJBLOO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE40606A322
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 02:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muSJBLOO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 175E91F000CE;
	Fri,  4 Dec 2026 02:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351279;
	bh=3IjNg/umYeRbsEiIU+kGnwR8GP0Rykr9VS9TiXpqYLE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=muSJBLOOi+2QsAk8CA0y/6P7GKpGjTjTKUWSRC8FqVVaovAOqBSmdNDeZZcc6b8v5
	 Zvxx2ir7y98WVmceS+06mPWj3R70xHMA79G29LxqAoEhkuubAOhffreLknwUhkrnLE
	 eyFjvL+XLBB0A0fWZE7EuaowfSeeoRbeFrUc8iY2HKJRF5kjMEz2M0ExXxVBwgglzT
	 E4TDYJx5BXDY+jG8TPIF2rBEZLu0gzLrhW67wxMJ+co5b5sIoHjZq2YvQTsln7aBwI
	 1rKhf06c3EEXC6mj+KHnIykKcD2vST2CxvZJurBhi7piLVz7CLHjkNwLGinoU0qOKP
	 Tll1wk/WKckJw==
Message-ID: <sashiko-outbox-248971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (vexpress) use IS_ENABLED() for
 CONFIG_REGULATOR_VEXPRESS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <179635096045.74470.14679551183623100373@163.com>
References: <179635096045.74470.14679551183623100373@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:27:58 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

> Both the Versatile Express regulator and hwmon drivers match the voltage
> node. The hwmon driver is intended to expose voltage only when the
> regulator driver is not configured; its current guard still claims
> voltage when the regulator is modular.
>=20
> Use IS_ENABLED for the voltage attributes and match entry. The other
> hwmon sensors remain available.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 48ed88772446 ("hwmon: Versatile Express hwmon driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179635096045.74470.=
14679551183623100373@163.com?part=3D1
