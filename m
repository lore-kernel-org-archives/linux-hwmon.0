Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193500;
	b=MESnBRFIanhOt1Cu6febe/BpxPTGjwdxcu/3EF0lQrTQ7PW3+UuUY/9LetRAWmjhJNY4
	 ODCZRXPgeio++bIfsEbSEg4mXR9jNOxGdYIxY5RcHFSkfmQ76vV12YDcvmrrJDMsfA/BI
	 znuuONo82CRacbDawGXQdKf6KUS7mu4dbRFh8w1i42Gx0z9yAOwo/ft/ZS3pdq5T+Ey/J
	 E7Gxg9t04wuhCFde6rnIdf1ThMf2o2i02dO2/HOiI6PjhbnDLRmxNMLGMvm3tV2HdQddK
	 Jmt2zj295MtSTuLfqvdpLqwlkJuFvpjrA1iT5WKjX5r70JaEiTyKLk6fNfG1tbB53ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OazSYtdD0WmdMcT5YP/7HkDRGrI5rYV403v3B2aCi9Y=;
	b=G8ccR0bJSuPcupEWlr3to+IAsXSH3+QLl8V3hxIEKwqQd1qab2FCgI7c0OunMkz97YcK
	 gGlgariyI9MGkBUIkkRnCkVsrblCUIs8PDd1+FKhfJytTCVB5sN7itW/sn1jG1kG3YGI9
	 tttHrf1ay0COxbHTYyrrXmor9A3syhx8WdCt1HSgwJMclRK2lOfre1m8Y9gCcYUjnhl8H
	 4bCG2B2/cU6cw85ZHtemV0IMUjrMyMRtcvQ9diBFU9YfbjAmM/D2Z55nK2R9v/6ECeJmo
	 bv0b2rQiIkZS+d3F5UluqX5zXHnznSNArm886C0N76YGKIBkLIWQ78UpzGIB2k2TPbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+QUhrfr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8F0606A327;
	Sun, 13 Dec 2026 20:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+QUhrfr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766BD1F01566;
	Sun, 13 Dec 2026 20:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193500;
	bh=OazSYtdD0WmdMcT5YP/7HkDRGrI5rYV403v3B2aCi9Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E+QUhrfrxSxQ+iJlDE7JLvW8sRxJZ01s6e8w0YlGtzES5mo6SkxsItWfqnmzHabVv
	 b0yhrIsqbgNEKiCw9BXLvgd3D/d/JreJLuNIJPDgDhlcwkRwfO60Pa/p32oR0Bxwu1
	 RAbQl2wic8D8ceELMmd26CTrdnYfbmgingDGR9PVH7cNAkCCUmGgm/iHoFhCXEGRdL
	 EVrJT57AViThvxNuK8lOcWHyPOAEwSme9Gh8ut/iEYNCsSE/BGCByJMlE9hrW5q1sf
	 V63TaVBcLjDUhX5pGobWPAfoAnzVfREOU0QlX6U/2JAlhrnJ1vD8lxlAcFB88sUtqU
	 uUpU2AGmOuqGw==
Message-ID: <sashiko-outbox-267214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: hwmon: pmbus: Add mps,mpq8645p
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Debjit Ghosh" <dghosh@juniper.net>, linux-hwmon@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213201746.4057929-2-dghosh@juniper.net>
References: <20261213201746.4057929-1-dghosh@juniper.net>
 <20261213201746.4057929-2-dghosh@juniper.net>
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
Date: Sun, 13 Dec 2026 20:24:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: hwmon: standalone mps,mpq8645p lacks fallback or
  rationale
--

commit c8b35b725e0920e139e5eea1fd29727667898b0c
Author: Debjit Ghosh <debjit.ghosh@hpe.com>

dt-bindings: hwmon: pmbus: Add mps,mpq8645p compatible

This patch adds the mps,mpq8645p compatible string to the mps,mpq8785
PMBus regulator binding schema with a maximum divider ratio of 1023.

> diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.ya=
ml b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> index d7a32fb3b7af6..c783b682264e3 100644
> --- a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> +++ b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> @@ -18,6 +18,7 @@ properties:
>        - mps,mpm3695
>        - mps,mpm3695-25
>        - mps,mpm82504
> +      - mps,mpq8645p
>        - mps,mpq8646
>        - mps,mpq8785
> =20
> @@ -45,6 +46,7 @@ allOf:
>            enum:
>              - mps,mpm3695
>              - mps,mpm82504
> +            - mps,mpq8645p
>      then:
>        properties:
>          mps,vout-fb-divider-ratio-permille:

[Severity: Low]
As reported by Conor Dooley on v2 [1], should mps,mpq8645p use a fallback
compatible (such as mps,mpm3695 or mps,mpm82504), or explain in the commit
message why a fallback cannot be used?

In this schema and commit "hwmon: pmbus/mpq8785: Add support for MPS
mpq8645 device", mps,mpq8645p has the same constraints and driver handling
as mps,mpm3695 and mps,mpm82504.  Without a fallback compatible, older
kernels cannot bind, and the v3 message does not explain why none applies.

Also, the commit message says maximum 1023 is as used for mps,mpq8785,
whereas mps,mpq8785 uses maximum 2047 and mps,mpm3695 and mps,mpm82504
are the compatibles sharing maximum 1023.

[1] https://lore.kernel.org/r/20261210-sliver-pager-7b4bfb8d8d76@spud

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213201746.4057=
929-1-dghosh@juniper.net?part=3D1
