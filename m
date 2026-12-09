Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859386;
	b=FkuAeCKFjhBkOQzQQmRvsd3siw+Puy0J3Vu1AcbXf6MJzVBWOUFAmYi2s2L3ph/tF3S8
	 dAFOxOUkP/PHTRqOQ/XZeTCfOjoYQ2VuY3OdReGmA4yiLDDeiUtG6pItDq0IMXl/h8/dH
	 O/XrytkJ9SCo+r6XLqi2OsSiokpJsAvsGo7gcWURRW9Q2fzcVTyd7ytODGv+Nf19Kruyw
	 0xoW33Va4GWMbt6Imq+Rw3I6F67KndVP9jv5VOadO+/lFK+W0rEI0AuimCCmf/I99bTPG
	 f08MCm10wjx8joWOO/4Hu1nKbwl5lzobSFgGYyOJk9ChJc4/dGbiHOI6UoAM/QIMiQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zxezPS6yjcTRYXNlJS2V9g+swJN3B3/uSls6r35Xlc4=;
	b=vhHArn459KZKlB7Y5UMbLPtby60OsbaKGGpEOvuyhL0Mxn8b79RDki239m77lGXDoWWf
	 bTruZ5ZyK35ahx4cXue5aAFfq7SNhiVHcvz482kWbQmAW8a2xHs2IdZQ79C/LPUF0YRze
	 FxpkUnXx11gJv3BOtQmICK/rxNGY/4c8AJJSBZtrDs+LeDdOUSZX/Pk9TPqJwY8j3yqIS
	 Sw87b+V/zpDZefCJQEqI5Vr82X0FWo8mXqyIV9dFGWj34pAlTcLUccU0ISiqqPdwGiWyK
	 QEmYbRadseBLMMbaU8psWm9XoVts0cCaiXP/wVzZNgC5bPrhundUSw1A2MENmoPKl9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJrHAlyP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEEB606A31A;
	Wed,  9 Dec 2026 23:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJrHAlyP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A38F1F0092B;
	Wed,  9 Dec 2026 23:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859386;
	bh=zxezPS6yjcTRYXNlJS2V9g+swJN3B3/uSls6r35Xlc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PJrHAlyP2mqWhhZvJy9fM07iejxrVDGcMipZhUsCnpXqnOJO6/6MwGnCB3v1E0x0N
	 GELKbcAsq9oQ7e07deWQ1AtiIB7JGNioXYI5bBnjQRPNZ1tec4OKcxIP4zwRAaVCyF
	 KKzpHN395i4kqanwxcJYizF8WrePUyXprMs7vcvlnOTOhc8WMehZjRCGhObo2iIxev
	 YMT9ZCJsPGXCe9TCtE6kY352HLUlefwUNx7wVRcbQCWrIcGiG1hUigk0mWp1of0B2C
	 h32Hww29o+GvawPx/qFU5y0fRMoS1gHv7HfYD5IHzKubaK2DWwnFahlY8RzpE1O6U8
	 rqbi3t+u68KdQ==
Message-ID: <sashiko-outbox-259865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] dt-bindings: hwmon: Add mps,mpq8645p compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Debjit Ghosh" <dghosh@juniper.net>, linux-hwmon@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209233013.3461244-3-dghosh@juniper.net>
References: <20261209233013.3461244-1-dghosh@juniper.net>
 <20261209233013.3461244-3-dghosh@juniper.net>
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
Date: Wed, 09 Dec 2026 23:36:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: hwmon: binding patch ordered after driver patch
--

commit a4f750b80c80e4dd29f423aec9c9385f981b1f40
Author: Debjit Ghosh <debjit.ghosh@hpe.com>

dt-bindings: hwmon: Add mps,mpq8645p compatible

This commit adds the mps,mpq8645p compatible string to the MPS MPQ8785
PMBus regulator binding and allows mps,vout-fb-divider-ratio-permille
for it.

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

[Severity: Low]
Should this DT binding patch be ordered before commit
"hwmon: pmbus/mpq8785: Add support for MPS mpq8645 device"?

That earlier commit already adds mps,mpq8645p to mpq8785_of_match in
drivers/hwmon/pmbus/mpq8785.c before it is documented here, which triggers
checkpatch undocumented DT compatible warnings and goes against
Documentation/devicetree/bindings/submitting-patches.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209233013.3461=
244-1-dghosh@juniper.net?part=3D2
