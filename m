Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748418;
	b=gDXn4zFRtNG9NH4q+u5z8OZqRfTBrPO5MwXG+3N3sVk/a7vhMflKqUsiIbGK64l6b5RW
	 Bk3nQ0cWNTVOU+Srxh+8N+Dn/Qx3RWcA7T/4LYo5ynK8OIXlfHLSykNiOkpiclwFmFPXf
	 u7JOCBC60qaZDWPWNRZiP3GYQK6kJMR4kMpYVtoztHPrXth0+hzpPMqXCirjnaEpkJVDl
	 IH6h4n31UFNZP2aNVkJwt0OTDsY8l66BO6GMkjYH6MnvzbBVjeXjwAZoWoUDDu8rl06HT
	 0P3i5m42O+QCCEOJvQzn9mfiuvD/54O/WY8dirjqirE6EFIUWm2DNey456z4fEUsDDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748418;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=izXkTF2tIIDnbyptwbp/lkmJki0lmEqiRBl5j04kJI0=;
	b=lCYqb6RlJqEX/ueEf8LQAkGBs613oYINOK3Kz3O4yhVhcfL50BxJ8sMi3i5fj0CgY4HU
	 wiaQa+4K8cWM6ZhMS/kjt0q6WTL4AiAmL00PrhxSwwAToK1BFl2f6oiFheUbmVlw2DmrL
	 A1XjG9kSIwQa+VryQV5Cp4h/QO/YP++dOwF+WvhMXNk2eErcudXJjYmuhtpAj/xgvLlvt
	 dCh/815vowutea65s2tTND5Fiz8hYwnb5nrivjrI7NQU5Clslj7M9ZubhQAfAipsdpOPS
	 bUl7NevZQjfxs26FFk3HRc7JUG+Bv/4xAhsmMd/f5zGENNO39ejAcJB8lQgnJObojNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I2NP/C2H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6067606A689;
	Tue,  8 Dec 2026 16:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2NP/C2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415071F00A04;
	Tue,  8 Dec 2026 16:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748417;
	bh=izXkTF2tIIDnbyptwbp/lkmJki0lmEqiRBl5j04kJI0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I2NP/C2HAAbVNvLQovoOwiNXTTSQirWZqqyRUPouK9W5B28WCEc187nR0LTbSbO6W
	 8oqktD8PZMlYSV46GaV3ERj2VQ8Zm4KjAP6JJO6zE1OjqXNiOJufSXEv9GCu8wnN3M
	 RQboEdU606deS5LXFd1p3Pk6hpxrRzGbj62DsY+6hQq6OVYPiKZZDrFjHoz6WtYZNU
	 XL0A1BbZoYIvV150fY4AmGc+K2YB4+zZRBuCqN3jPN18sokBDYgTuy57nCKD9SNc4d
	 L9KnMJCREcbv1ZdJ0GQQL3IwdzEXE7aS77ghXtQL8PF8R2V26yGRJDS6XyQ9x8llJG
	 b7xIwkpQjESAQ==
Date: Tue, 8 Dec 2026 10:46:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Guenter Roeck <linux@roeck-us.net>, devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Yuval Raviv <yuval.raviv@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 2/3] dt-bindings: hwmon: ina2xx: add ti,ina236
 compatible
Message-ID: <179674841555.933942.14627817102441183258.robh@kernel.org>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
 <20261201174532.3114634-3-florian.fainelli@broadcom.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201174532.3114634-3-florian.fainelli@broadcom.com>


On Tue, 01 Dec 2026 09:45:31 -0800, Florian Fainelli wrote:
> From: Yuval Raviv <yuval.raviv@broadcom.com>
> 
> The INA236 is electrically identical to the already-supported INA232
> (same calibration/shunt/bus-voltage/power-LSB characteristics, no
> configurable shunt-gain). Add it to the compatible enum and to the
> same ti,shunt-gain/ti,maximum-expected-current-microamp exclusion
> lists as INA232.
> 
> Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
> [florian: commit message, description]
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> ---
> Changes in v2:
> - None.
> 
>  Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

