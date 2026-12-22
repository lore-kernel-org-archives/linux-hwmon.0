Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938601;
	b=XlZjiTuCyQGysiHdmReFobQMXE4KAeS+1Mfr/vgxCOd1GXdhbKC8e2XJFfPHHyXYfF1G
	 bpVgwFsWsucR7vbkO4UxInB3WQtAODuwIoq/ou5Xq42IY7oIz453KnjERTBZPSUciSWFO
	 8J+8GJ5NtvQv/O65ktTUGRldX7v5545gKS7PqE/GJQXjIsuLewUHRPRVIEbtEldncykam
	 I8p7jNePcGtjagX6SGojOB0kxmVVOhA0SmDgMSnNoKgtsPNUCRbJq0TzbJnppcdfeTmMj
	 G4IHAOYeuVnzZOHoyj6bZkvvlcpTHR5U9knv6Vu+jDlm0q1Nh7YK+j18Z62UQMj7XBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fg0CX70UiQNgS6czsYVvObBWKCjfZ/YJJ8z7SeXUcqo=;
	b=xvLogtGzTjcdR/evtQz3Yy/2gGia6Fn+nBoYLLBVMqgJlicam9NPpj8yGLnse8MXmzOW
	 Gc4/Fn4dRXStqfuDxiaxER1kzOl9bb1bz/SVFd5VI0XbkrC6+sqPB0y/LvUdn0SwhgE63
	 CVP3tABA6MU2+RJt/3rcQS3/nOYlXFwsmnidkUcPKNONGJ4w3NGGQESr0YoSy3nxq59bm
	 0tI/ZvwXGa6cBqxBi9Pg2TAYEPUhlzWA9go6MwhPNWmzzoiuLEBX+XwJGUh2gV4gB0yc5
	 w5t7S4119+7Aomg2eWYx+VdzjsoKca0VkLzfsAt3ed3yIt1eW4VI5hS29O4QetOcvoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mt1bbTTa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9754F606A333;
	Tue, 22 Dec 2026 11:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mt1bbTTa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BA401F000DB;
	Tue, 22 Dec 2026 11:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938601;
	bh=fg0CX70UiQNgS6czsYVvObBWKCjfZ/YJJ8z7SeXUcqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mt1bbTTaW6PMgLwmNuPU1yaAgxOoheRAGCDS2OVaZKYEYT5lJAEzLKaFs3EfhUnS+
	 iCH9+aX/NjODKzETSsefbPD/dKJSb7Dgj/ddshBEKMLnZoTW/9zepceHW5zxIyueIw
	 mNnpXeDuO4g/ebHlAt79euvy8smtisP65uA7gdI/43KAkpj9biVNJzRoeobWlb3ed7
	 YFOClwz/3SXgM7sJx50G/Jh9Hv1Rhq/Lf2lHe8PMkRayar94bV43dMOXiA1HvJ+hX1
	 CXXJ0IQOQTkxNp/Uc6LKiAnrxmh9Xxp2fgpkpooS1yQE1CgC2t7TpA10dY1fn92JpV
	 DKee7f6CO10cQ==
Message-ID: <sashiko-outbox-284189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] dt-bindings: hwmon: add DIMM thermal sensor
 properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akshay Gupta" <Akshay.Gupta@amd.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222111012.35092-3-Akshay.Gupta@amd.com>
References: <20261222111012.35092-1-Akshay.Gupta@amd.com>
 <20261222111012.35092-3-Akshay.Gupta@amd.com>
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
Date: Tue, 22 Dec 2026 11:23:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: hwmon: amd,sbrmi caps 2-DPC to channels 0-7 and
  16 DIMMs
--

commit 958527ba4de36d0603dff94df5a1ba71fb55055e
Author: Prathima Lk <Prathima.Lk@amd.com>

dt-bindings: hwmon: add DIMM thermal sensor properties

This commit adds optional amd,dimms-per-chan and amd,dimm-ids properties to
the AMD SB-RMI device tree binding to describe the DIMM thermal sensors
exposed through the SB-RMI mailbox.

> diff --git a/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml b/Doc=
umentation/devicetree/bindings/hwmon/amd,sbrmi.yaml
> index 353d81d89bf54..105e5c8768126 100644
> --- a/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml
> +++ b/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml

[ ... ]

> @@ -33,10 +32,58 @@ properties:
>        \[open source SoC register reference\]
>          https://www.amd.com/en/support/tech-docs?keyword=3D55898
> =20
> +  amd,dimms-per-chan:
> +    $ref: /schemas/types.yaml#/definitions/uint8
> +    enum: [1, 2]
> +    default: 1
> +    description: Number of DIMM slots per memory channel.
> +
> +  amd,dimm-ids:
> +    $ref: /schemas/types.yaml#/definitions/uint8-array
> +    minItems: 1
> +    maxItems: 32
> +    uniqueItems: true
> +    description: |
> +      Mode 1 SB-RMI DIMM_ADDRESS of each DIMM thermal sensor to report.
> +      Encoding: bit[7]=3D1 (Mode 1), bit[6] sensor (0=3DTS0, 1=3DTS1), b=
it[5]
> +      reserved, bit[4] DIMM slot, bit[3:0] memory channel ID. With one D=
IMM
> +      per channel bit[4] is 0; with two, the memory channel ID is 0-7.
> +      When absent, the TS0 and TS1 sensors of all 16 DIMMs are reported.
> +
>  required:
>    - compatible
>    - reg
> =20
> +allOf:
> +  - if:
> +      required:
> +        - amd,dimms-per-chan
> +      properties:
> +        amd,dimms-per-chan:
> +          const: 2
> +    then:
> +      properties:
> +        amd,dimm-ids:
> +          items:
> +            oneOf:
> +              - minimum: 0x80
> +                maximum: 0x87
> +              - minimum: 0x90
> +                maximum: 0x97
> +              - minimum: 0xc0
> +                maximum: 0xc7
> +              - minimum: 0xd0
> +                maximum: 0xd7
> +    else:
> +      properties:
> +        amd,dimm-ids:
> +          items:
> +            oneOf:
> +              - minimum: 0x80
> +                maximum: 0x8f
> +              - minimum: 0xc0
> +                maximum: 0xcf

[Severity: Medium]
Is capping amd,dimm-ids at 32 items and channels 0-7 when amd,dimms-per-chan
is 2 too restrictive for the generic amd,sbrmi compatible?

The amd,sbrmi compatible in drivers/misc/amd-sbi/rmi-i2c.c covers platforms
including Turin (12 memory channels) and Venice (16 memory channels), as
listed in drivers/edac/amd64_edac.c:per_family_init().  Mode 1 DIMM_ADDRESS
already encodes slot (bit[4]) and channel ID (bit[3:0]) independently.

Because the 2-DPC allOf branch rejects channels above 7 and maxItems is
capped at 32 (with a 16-DIMM default when absent), a 12-channel or
16-channel 2-DPC board cannot describe channels 8 and above without failing
dtbs_check.

Allowing channels 0-15 (0x80-0x8f, 0x90-0x9f, 0xc0-0xcf, 0xd0-0xdf) in 2-DPC
mode and raising maxItems to 64 would avoid locking a 16-DIMM limit into the
binding ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111012.3509=
2-1-Akshay.Gupta@amd.com?part=3D2
