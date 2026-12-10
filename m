Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905968;
	b=V6wFyTXEtvEGIDbIH/gERmpYStkiJVYWJSXUmRt9mNBSxuGoqfDGvbHiWDvzWcjZju5k
	 VptaUnZ/VA5NJ6WOZLXFOOrgyQPyP+KacqE+nFVKH5hf6r+C+NzEIaDH8KGkva4N7bEzy
	 GgRqa91hlNnJfn8HbuIvlx49rIV2qDRkVd03tjwxKcLOvXDkOhy9oi49/CYADujdrwYAO
	 ljqzrHu7L5/a5DE8I0gOkIPIA1bOqZCB3om3IeMLSx5DUJmn2ZmlnJORIllqeTB/aVcYf
	 MyuDjRxQr+ukiSsNaYHWOD0rqohkwmdzdHkTcx72s6hin7v8DWVZ1pcZFcFP4H7S++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Sm73PT7DOhsqY0D8ziVrE+YaZ2oI5/PYje8uLbgFCI=;
	b=4FF2JQ96ze/AkO1Xaqa2CytbwGK7Dl46Mx8oVcLnrXUoGUOG+O1UPUjc4pirlZuzVxL+
	 nu8AsPl4duA8/bGVzoCimdYEs8iV15MjGpCDl54yWUjmXNi+GSxrf7NYhGeIBZEnXT2ks
	 MSVSseud43DwhXllfBxG7/K077hLCbV6Vyjnv3ETN4PPZcKyUuUk295f+h4GrRXdv3lxd
	 SJXJ7ZgZqxPO2yswb9bqfC3nWiFfzFkLof/HfQVnKp8VOmkloQOQUdqX2haWXBpggVpTv
	 MCpj89Wl1eSQwb4spa5PwiqPqn4XQOLXMUXiujHnC0GL6rab3oIt7i87eDXpcSGN64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5LDU3CK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E16606A31D;
	Thu, 10 Dec 2026 12:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5LDU3CK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 412921F0092B;
	Thu, 10 Dec 2026 12:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905968;
	bh=3Sm73PT7DOhsqY0D8ziVrE+YaZ2oI5/PYje8uLbgFCI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m5LDU3CKdFlvWlYp3vTdwj93JZzu4weGmFnwy/io3yaVBWG2xDSbIPpkvcKDlzCSS
	 bLsiQsvOl6o5iXDF09L72yyAFnIBypr/vpDPfSSJZrcav++b5rA+UU4G87l9OeMC2U
	 laapNOIa5L4ut/l+APQup7dnWmA7AkPOrQAGijfjkagGExbDIo75OS8c0Hcl7cUMAx
	 Pxbus1slMpk8Me5DOgy9jt0H2n/Jb0g5KdBXaZ/9QwQn7JCTm8HOsJF9A5mldCF+P2
	 Nam0V2nQ0ErmWRHFMKjg0zkxv57X+vPRJy9uf8dRV9BDHzi0l52HrPnl85SoAXsPBE
	 8ywvI7ltKWpfQ==
Message-ID: <sashiko-outbox-261049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] dt-bindings: hwmon: add NXP PCF8591
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-hwmon-pcf8591-v1-v1-2-c68a0f3b769b@qq.com>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-2-c68a0f3b769b@qq.com>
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
Date: Thu, 10 Dec 2026 12:32:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: hwmon: nxp,pcf8591 duplicates trivial-devices,
  omits HW props
- [Low] dt-bindings: hwmon: nxp,pcf8591 binding ordered after driver
  commit
--

commit e4b1497bc009ea632ee4b5e5986aa0703c655825
Author: Miao Tianzhong <3514767322@qq.com>

dt-bindings: hwmon: add NXP PCF8591

This commit adds a standalone devicetree binding schema for the NXP
PCF8591 8-bit A/D and D/A converter with compatible and reg properties.

> diff --git a/Documentation/devicetree/bindings/hwmon/nxp,pcf8591.yaml b/D=
ocumentation/devicetree/bindings/hwmon/nxp,pcf8591.yaml
> new file mode 100644
> index 0000000000000..b7bff64695fe4
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/hwmon/nxp,pcf8591.yaml
> @@ -0,0 +1,39 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: nxp,pcf8591

[Severity: Low]
Should this binding patch come before commit "hwmon: (pcf8591) convert to
hwmon_device_register_with_info()" in the series?

That commit already adds nxp,pcf8591 to pcf8591_of_match, which leaves the
compatible undocumented in isolation and triggers checkpatch warnings.
Per Documentation/devicetree/bindings/submitting-patches.rst, the binding
patch should precede the driver patch.

> +
> +  reg:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false

[Severity: Low]
Should nxp,pcf8591 either describe the PCF8591 hardware properties here or
be added to Documentation/devicetree/bindings/trivial-devices.yaml?

As written, this standalone schema allows only compatible and reg with
additionalProperties: false, which duplicates trivial-devices.yaml while
rejecting board devicetrees that describe PCF8591 hardware resources
during dtbs_check.

Per Documentation/devicetree/bindings/writing-bindings.rst, a dedicated
binding should describe the hardware (such as power and reference voltage
supplies, external oscillator clock, and analog input wiring mode, like
ti,adc128d818.yaml does) even if the driver does not yet consume them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-hwmon-pcf8=
591-v1-v1-0-c68a0f3b769b@qq.com?part=3D2
