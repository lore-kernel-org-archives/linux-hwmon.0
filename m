Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575467;
	b=xCZE/rSa2e6wbVy8e7XOKNaQqggrpnGEld4lKGZMgPmw1L1k4x2PoB2Nu1IqTMb6COLz
	 SeLpkG8k2AHsYHpf/C4/Y4z+rNnjpH63+LXcXOB8wIdeNsAqZqG/3y9XiRGprsZ5f6biK
	 54SHn3pCjrnBekiwF/k+mzfXIJQPpUdphosPbcAzE3rCRajn0Rp3ztmsrXo+2WCbDWTVV
	 3QfFkBXeduDmUlrjnCEQMXHxDFneQGL75yaBDMq2QY5xXuLjAEuvhbrwKwB1S9If6EBC9
	 U+jXKBgrtAKFYj2Jw7l/nplUKZL/OVDqi8FCF6Io0cbVclnNM8toioxFQb0LbvPX4eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hynRMyAvSB/WbCNcTm5HV3MyILBle6f+o8mKSDifsYE=;
	b=Yaj7oYKj888ePnRvJaAbNOlq0zPb/M8tGGcJS6ywKIHVxV2n5TREa6CSDqaYNTEn0dDK
	 UULIl/fzHv/p7sIz65RaWqFxndilV1NAnc3W8E4gXQKz/yeVZVXQ+giiZdD/ztLZ2PktQ
	 op/E7nxHo0JHj7CtUwoUS3JzCnm6kK0/TwmzFk6F778lLh2oCASxJiJF/QesOqswLFNLG
	 O+kkz1So2UoFVtVs08YjKjyhXszJ2Gz1h/0FmvcIT7dLD5ue6c8B7KkjNot4FIpXtzKKE
	 FXQRAtwprb1ucMa/V215qRge6hlA4Trf/iQX8LJ0Lp5TxVP53gs54VJU+GAULuWIpxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deMgeZme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801F7606A31D;
	Fri, 18 Dec 2026 06:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deMgeZme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C161F000D9;
	Fri, 18 Dec 2026 06:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575467;
	bh=hynRMyAvSB/WbCNcTm5HV3MyILBle6f+o8mKSDifsYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=deMgeZmeDdZ3d2qxeC/yipKvcSiMY3AFxag2Iiz+FteepRnPS3AjaHifczCiFZPvF
	 AbbwUPQjXl/XlrGQrSu1x6iCKoNGnWRd9kWrV/aoOTPUwJ2j955Wz2v2O7sfK1UErG
	 KrsH4pTAUH9+/V/JmnV8b2TpLGoiNPo+mA0EayHyl2pyJmCxyOxrz6DTVGO9H2Y2tI
	 RbvIwrL4MazV4lvWSeqKRKO4FmTB5nfuTKKHjCL5HMSIfORjK2mpSYsyM54GrAxv2B
	 fpIxJ5hautL5rzeiFhE/VjiMOxfncLIytND1xFeMHPE3hatspWXts1QN2AjKMg45d2
	 zVqo/VicbtgKQ==
Date: Fri, 18 Dec 2026 07:31:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH v3 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
Message-ID: <20261218-truthful-infallible-bustard-0afbb7@quoll>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
 <20261214165301.24998-2-cheng-yang.chou@linux.dev>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214165301.24998-2-cheng-yang.chou@linux.dev>

On Tue, Dec 15, 2026 at 12:52:52AM +0800, Cheng-Yang Chou wrote:
> From: Stanimir Varbanov <svarbanov@suse.de>
> 
> Add a binding for the ADC in the Raspberry Pi RP1 I/O controller, a
> 12-bit SAR ADC with four external inputs and an internal temperature
> sensor. The binding also describes the ADC interrupt and DMA request,
> which a polling driver does not need.
> 
> What the external inputs connect to depends on the board, so the
> binding includes #io-channel-cells, which lets a board describe devices
> that consume them. The hwmon driver added next does not provide these
> channels to other drivers, but an IIO driver could, without a change to
> the binding.
> 
> Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> ---
>  .../bindings/hwmon/raspberrypi,rp1-adc.yaml   | 66 +++++++++++++++++++
>  MAINTAINERS                                   |  7 ++
>  2 files changed, 73 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

