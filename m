Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106369;
	b=heEkLtDNTB30Nk8+9FrlTEFPVrMBTEtneKAo7O0HwKICH66KRXQ8uke2OBETfHIQBS/2
	 thQDRFyKLwzPojnyr0lbY8KjYkxFGyE1JKvBVN+XbzP2t4uM6BcVDMOKCV7wEp42vlVko
	 r0y+FUP1+rpjCS5w0hdi4kXZVeCWWp+oRfa7ksSOTAcnb4Xd5DcqFw9MOkeDBnTezSuQ3
	 PFcMNo0ymNTOGq0cMjlDpAIb6ki19XkNjzGeZqG3aZQBgd1ora6veYh96HxwNFYS/SHt4
	 6ip4mI4SxE+bOO4iuHAzytIJpRSBoSdtl9dufpha3loiWcYvdDov0zFdw4FEe9rvT7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K37o/qK/ulc2c49WkpL6vbKxH5ysNrXBjTzPVMzecBM=;
	b=Do0+vtXtRNd8qEZKkiGLwkZAlsy+nXwh6gDHK2lvhSQcvVd3TNW87DOnRWzNoykcP5xB
	 urcyfm+GkuuQjRKXTHtPLXQ19s0z0PjMfbIZZLgeMAuoCz5vIcKk6Em5NzKPl/ZyqWxCg
	 oxQXPuZFfkahkfBYBtW4y6Ll16VuNdgnoXVcut69QxKwhT0a364iOyVp4+k+7BuwmeKDU
	 KdJTZfX4OQiTN4jSb9IujfPk3hk1mrTsknaBQN2g1rgdIojuLKqMaJQA098M/BdoEWAE6
	 bNmwY9MplBQk4Hkc/IpwSD+aB5KusWs7/PIjghpRryWaeyvgNTXZvkNP090QV2xswBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7yhOS7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A45A606A31A;
	Thu, 24 Dec 2026 09:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7yhOS7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DAA41F000DA;
	Thu, 24 Dec 2026 09:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106369;
	bh=K37o/qK/ulc2c49WkpL6vbKxH5ysNrXBjTzPVMzecBM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D7yhOS7zX08s52Zy7Vm4stC0VUEu1Qir9b1ANBV8Zv+CiSyKSeYmc8xKSeOTynpTS
	 vQ4l0P8QZ+KrlDSdU1TtDI5ZLNKeHrPw7dMuWUhdecZZjfesJ6tMXpHMtVsQvpGiYH
	 nuPhC/pralHGl3LuFcQMfff3Fj9Joz/E2lrWaZVAZqE6iPFiidAwJtK0AVZAhbTxWf
	 UVKJsFj2YMxnTuEP1KKrg6s53r2ZpMhc55TIXpGrXkxG6YXMRAPkF3ok9zzsglx/WR
	 l8TJj17U8BPJSOgwBC/reefobUcLEmQwhnuTTME3gw6b8eNJ3T6+gs4FXvwVcEjRSn
	 z1sau6fZkX1hQ==
Date: Thu, 24 Dec 2026 10:59:25 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: wenswang@yeah.net
Cc: rdunlap@infradead.org, conor+dt@kernel.org, linux@roeck-us.net, 
	corbet@lwn.net, robh@kernel.org, ythsu0511@gmail.com, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, krzk+dt@kernel.org, 
	devicetree@vger.kernel.org, skhan@linuxfoundation.org
Subject: Re: [PATCH v4 1/3] dt-bindings: hwmon: Add MPS mpq8746
Message-ID: <20261224-lurking-awesome-husky-7cddab@quoll>
References: <20261224032542.1906112-1-wenswang@yeah.net>
 <20261224032651.1906296-1-wenswang@yeah.net>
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
In-Reply-To: <20261224032651.1906296-1-wenswang@yeah.net>


On Thu, 24 Dec 2026 11:26:49 +0800, wenswang@yeah.net wrote:
> From: Wensheng Wang <wenswang@yeah.net>
> 
> Add support for MPS mpq8746 controller.
> 
> Signed-off-by: Wensheng Wang <wenswang@yeah.net>
> ---
> v3 -> v4:
>     Add mps,mpq8746 to allOf block in mps,mpq8785.yaml
> 
>  Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




